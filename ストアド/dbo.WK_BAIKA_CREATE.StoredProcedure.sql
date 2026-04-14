USE [testfg]
GO
/****** Object:  StoredProcedure [dbo].[WK_BAIKA_CREATE]    Script Date: 2024/07/30 17:21:57 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
/**************************************************************
'*機能：WK_売価タリフを作成する処理
'*処理概要： 売価登録画面と売価選択画面とで共通で使用している。
'*      売価登録画面と売価選択画面とで共通で使用している。
'*      その為、@in_mode(0:売価登録,1:売価選択)を追加し
'*      判定
'*
'*作成者：
'*作成日：
'*最終更新者：H.N
'*最終更新日：2024/08/15
'**************************************************************/
alter PROCEDURE [dbo].[WK_BAIKA_CREATE]
  @in_mode  NVARCHAR(1)      -- 2024/08/15 Nomoto追加
, @in_tanto NVARCHAR(500)
, @in_sensya NVARCHAR(MAX)
, @in_kuni NVARCHAR(MAX)
, @in_hatuti NVARCHAR(MAX)
, @in_tiiki NVARCHAR(5)
, @in_tyakuti NVARCHAR(MAX)
, @in_sagyokeitai NVARCHAR(4)
, @in_tekiyouEndDate_s date
, @in_tekiyouEndDate_e date
, @in_contenaType NVARCHAR(MAX)
, @in_surcharge_date date
, @in_seikyusakiCD NVARCHAR(MAX)
, @out_run_no VARCHAR(36) OUTPUT
, @out_return BIT OUTPUT
, @out_message NVARCHAR(MAX) OUTPUT
AS
BEGIN
  BEGIN TRY

    DECLARE @検索請求先CD NVARCHAR(9)
    IF @in_mode = 0
      BEGIN
        SET @検索請求先CD = 'FAK00001'
      END
    ELSE
      BEGIN
        SET @検索請求先CD = NULL
      END
    
    
    -- 一時テーブル(#TEMP_BAIKA_HISTORY)定義
    IF OBJECT_ID(N'tempdb..#TEMP_BAIKA_HISTORY', N'U') IS NOT NULL
      DROP TABLE #TEMP_BAIKA_HISTORY;
    CREATE TABLE #TEMP_BAIKA_HISTORY (
      [管理NO] nvarchar(36) not null
    , [ルートCD] NVARCHAR(5) NOT NULL
    , [船社CD] NVARCHAR(3) NOT NULL
    , [発地CD] NVARCHAR(5) NOT NULL
    , [着地CD] NVARCHAR(5) NOT NULL
    , [原価項目単位CD] NVARCHAR(4) NOT NULL
    , [作業形態CD] NVARCHAR(4) NOT NULL
    , [請求先CD] NVARCHAR(9) NOT NULL
    , [履歴] INT NOT NULL
    , PRIMARY KEY (管理NO)
    );
    CREATE NONCLUSTERED INDEX TEMP_BAIKA_HISTORY_IDX ON #TEMP_BAIKA_HISTORY
    (
	  ルートCD, 船社CD, 発地CD, 着地CD, 原価項目単位CD, 作業形態CD, 請求先CD
    );

    -- 空文字⇒NULL
    IF @in_sensya = ''
    BEGIN
      SET @in_sensya = NULL;
    END;
    
    IF @in_kuni = ''
    BEGIN
      SET @in_kuni = NULL;
    END;
    
    IF @in_hatuti = ''
    BEGIN
      SET @in_hatuti = NULL;
    END;
    
    IF @in_tiiki = ''
    BEGIN
      SET @in_tiiki = NULL;
    END;
    
    IF @in_tyakuti = ''
    BEGIN
      SET @in_tyakuti = NULL;
    END;
    
    IF @in_contenaType = ''
    BEGIN
      SET @in_contenaType = NULL;
    END;

    IF @in_seikyusakiCD = ''
    BEGIN
      SET @in_seikyusakiCD = NULL;
    END;
   
    -- #TEMP_BAIKA_HISTORYの登録
    INSERT INTO #TEMP_BAIKA_HISTORY
    SELECT
        管理NO
      , ルートCD
      , 船社CD
      , 発地CD
      , 着地CD
      , 原価項目単位CD
      , 作業形態CD
      , 請求先CD
      , ROW_NUMBER() OVER (PARTITION BY ルートCD, 船社CD, 発地CD, 着地CD, 原価項目単位CD, 作業形態CD, 請求先CD ORDER BY 契約期間終了日 DESC, 契約期間開始日 DESC) AS 履歴 
    FROM
      (
        SELECT DISTINCT
            BAIKA.管理NO
          , BAIKA.ルートCD
          , BAIKA.船社CD
          , BAIKA.発地CD
          , BAIKA.着地CD
          , BAIKA.原価項目単位CD
          , BAIKA.作業形態CD
          , BAIKA.請求先CD
          , BAIKA.契約期間開始日
          , BAIKA.契約期間終了日
        FROM
          T_売価情報 BAIKA
        LEFT JOIN M_SB_港 H_M
          ON H_M.港コード = BAIKA.発地CD
        LEFT JOIN M_仕入売価地域関連 TIIKI
         ON TIIKI.港コード = BAIKA.着地CD
        WHERE
            NOT EXISTS ( 
              SELECT
                * 
              FROM
                T_仕入SB連携情報 SI 
              WHERE
                  BAIKA.管理NO = SI.管理NO 
              AND SI.処理区分 = 3
            )
        AND BAIKA.作業形態CD = @in_sagyokeitai
        AND EXISTS (SELECT * FROM STRING_SPLIT(ISNULL(@in_sensya,BAIKA.船社CD), ',') WHERE BAIKA.船社CD = value )
        AND EXISTS (SELECT * FROM STRING_SPLIT(ISNULL(@in_hatuti,BAIKA.発地CD), ',') WHERE BAIKA.発地CD = value )
        AND EXISTS (SELECT * FROM STRING_SPLIT(ISNULL(@in_tyakuti,BAIKA.着地CD), ',') WHERE BAIKA.着地CD = value )
        AND EXISTS (SELECT * FROM STRING_SPLIT(ISNULL(@in_contenaType,BAIKA.原価項目単位CD), ',') WHERE BAIKA.原価項目単位CD = value ) 
        AND EXISTS (SELECT * FROM STRING_SPLIT(ISNULL(@in_seikyusakiCD,BAIKA.請求先CD), ',') WHERE BAIKA.請求先CD = value )
        AND ISNULL(TIIKI.地域コード,'') = IIF(@in_tiiki IS NULL, ISNULL(TIIKI.地域コード,''),@in_tiiki)
        AND EXISTS (SELECT * FROM STRING_SPLIT(ISNULL(@in_kuni,H_M.国コード), ',') WHERE H_M.国コード = value )
        
    ) A

    -- 2024/08/15 Add -Nomoto-S
    WHERE  A.請求先CD= IIF(@検索請求先CD IS NULL, A.請求先CD, @検索請求先CD);
    -- 2024/08/15 Add -Nomoto-E
    
    
    --WK_売価タリフの登録
    SET @out_run_no = CONVERT(VARCHAR(36), NEWID());
    INSERT INTO WK_売価タリフ
    SELECT DISTINCT
        @out_run_no AS WK_管理NO
      , @in_tanto AS 使用ユーザ
      , '仕入' AS 仕入売価
      , SI.管理NO
      , SI.契約期間開始日
      , SI.契約期間終了日
      , SI.発地CD
      , SI.着地CD
      --2024.6.25 Add-Nomoto-S
      , SI.Freight区分
      --2024.6.25 Add-Nomoto-E
      , SI.船社CD
      , SI.ルートCD
      , SI.請求先CD
      , SI.原価項目通貨CD AS BASEFREIGHT通貨CD
      , SI.原価項目単位CD
      , SI.原価項目単価 AS BASEFREIGHT単価
      , SI.原価項目通貨CD AS GRI通貨CD
      , ISNULL(SI.原価項目単価, 0) + ISNULL(BAIKA.BASEFREIGHT単価, 0) AS GRI単価
      , SI.DOCFEE通貨CD
      , SI.DOCFEE原価CD
      , SI.DOCFEE単価
      , SI.[DOCFEE※通貨CD] AS DOCFEE_通貨CD
      , SI.[DOCFEE※原価CD] AS DOCFEE_原価CD
      , SI.[DOCFEE※単価] AS DOCFEE_単価
      , SI.THC通貨CD
      , SI.THC原価CD
      , SI.THC単価
      , SI.LSS通貨CD
      , SI.LSS原価CD
      , SI.LSS単価
      , SI.FAF通貨CD
      , SI.FAF原価CD
      , SI.FAF単価
      , SI.YAS通貨CD
      , SI.YAS原価CD
      , SI.YAS単価
      , SI.EBS通貨CD
      , SI.EBS原価CD
      , SI.EBS単価
      , SI.CIC通貨CD
      , SI.CIC原価CD
      , SI.CIC単価
      , SI.EMC通貨CD
      , SI.EMC原価CD
      , SI.EMC単価
      , SI.PCS通貨CD
      , SI.PCS原価CD
      , SI.PCS単価
      , SI.OBS通貨CD
      , SI.OBS原価CD
      , SI.OBS単価
      , SI.PSF通貨CD
      , SI.PSF原価CD
      , SI.PSF単価
      , SI.PSS通貨CD
      , SI.PSS原価CD
      , SI.PSS単価
      , SI.SEALFEE通貨CD
      , SI.SEALFEE原価CD
      , SI.SEALFEE単価
      , SI.CML通貨CD
      , SI.CML原価CD
      , SI.CML単価
      , SI.AMS通貨CD
      , SI.AMS原価CD
      , SI.AMS単価
      , SI.EFF通貨CD
      , SI.EFF原価CD
      , SI.EFF単価
      , SI.CAF通貨CD
      , SI.CAF原価CD
      , SI.CAF単価
      , SI.CRC通貨CD
      , SI.CRC原価CD
      , SI.CRC単価
      , SI.T_S通貨CD
      , SI.T_S原価CD
      , SI.T_S単価
      , SI.ADDITIONAL通貨CD
      , SI.ADDITIONAL原価CD
      , SI.ADDITIONAL単価
      , SI.HDS通貨CD
      , SI.HDS原価CD
      , SI.HDS単価
      , SI.[D_O交換費用※通貨CD] AS D_O交換費用_通貨CD
      , SI.[D_O交換費用※原価CD] AS D_O交換費用_原価CD
      , SI.[D_O交換費用※単価] AS D_O交換費用_単価
      , SI.[D_OFEE※通貨CD] AS D_OFEE_通貨CD
      , SI.[D_OFEE※原価CD] AS D_OFEE_原価CD
      , SI.[D_OFEE※単価] AS D_OFEE_単価
      , SI.CFSCHG通貨CD
      , SI.CFSCHG原価CD
      , SI.CFSCHG単価
      , SI.DRS通貨CD
      , SI.DRS原価CD
      , SI.DRS単価
      , SI.HDC通貨CD
      , SI.HDC原価CD
      , SI.HDC単価
      , SI.搬出料通貨CD
      , SI.搬出料原価CD
      , SI.搬出料単価
      , SI.[EMC※通貨CD]
      , SI.[EMC※原価CD]
      , SI.[EMC※単価]
      , SI.FAF_YAS_EBS通貨CD
      , SI.FAF_YAS_EBS原価CD
      , SI.FAF_YAS_EBS単価
      , SI.SPCG通貨CD
      , SI.SPCG原価CD
      , SI.SPCG単価
      , SI.予備4通貨CD
      , SI.予備4原価CD
      , SI.予備4単価
      , SI.予備5通貨CD
      , SI.予備5原価CD
      , SI.予備5単価
      , SI.予備6通貨CD
      , SI.予備6原価CD
      , SI.予備6単価
      , SI.予備7通貨CD
      , SI.予備7原価CD
      , SI.予備7単価
      , SI.予備8通貨CD
      , SI.予備8原価CD
      , SI.予備8単価
      , SI.予備9通貨CD
      , SI.予備9原価CD
      , SI.予備9単価
      , SI.予備10通貨CD
      , SI.予備10原価CD
      , SI.予備10単価
      , SI.予備11通貨CD
      , SI.予備11原価CD
      , SI.予備11単価
      , SI.FREETIME
      , SI.FREETIME備考
      , NULL AS サーチャージ改定日
      , NULL AS TTS通貨CD
      , NULL AS TTS単価
      , SI.備考
      , BAIKA.契約期間終了日 AS 契約期間終了日_検索用
      , NULL AS 過去GRI単価
      , NULL AS 過去DOCFEE単価
      , NULL AS 過去DOCFEE_単価
      , NULL AS 過去THC単価
      , NULL AS 過去LSS単価
      , NULL AS 過去FAF単価
      , NULL AS 過去YAS単価
      , NULL AS 過去EBS単価
      , NULL AS 過去CIC単価
      , NULL AS 過去EMC単価
      , NULL AS 過去PCS単価
      , NULL AS 過去OBS単価
      , NULL AS 過去PSF単価
      , NULL AS 過去PSS単価
      , NULL AS 過去SEALFEE単価
      , NULL AS 過去CML単価
      , NULL AS 過去AMS単価
      , NULL AS 過去EFF単価
      , NULL AS 過去CAF単価
      , NULL AS 過去CRC単価
      , NULL AS 過去T_S単価
      , NULL AS 過去ADDITIONAL単価
      , NULL AS 過去HDS単価
      , NULL AS 過去D_O交換費用_単価
      , NULL AS 過去D_OFEE_単価
      , NULL AS 過去CFSCHG単価
      , NULL AS 過去DRS単価
      , NULL AS 過去HDC単価
      , NULL AS 過去搬出料単価
      , NULL AS 過去EMC_単価
      , NULL AS 過去FAF_YAS_EBS単価
      , NULL AS 過去SPCG単価
      , NULL AS 過去予備4単価
      , NULL AS 過去予備5単価
      , NULL AS 過去予備6単価
      , NULL AS 過去予備7単価
      , NULL AS 過去予備8単価
      , NULL AS 過去予備9単価
      , NULL AS 過去予備10単価
      , NULL AS 過去予備11単価
      , SI.作業形態CD
	  , SI.円合計 + (SI.外貨合計 * ISNULL(BAIKA.TTS単価,0)) AS 合計概算
	  , BAIKA.粗利 AS 粗利
	  , BAIKA.粗利率 AS 粗利率
      , SI.外貨合計
      , SI.円合計
    FROM
      T_仕入SB連携情報 SI
    INNER JOIN T_売価情報 BAIKA 
     ON BAIKA.管理NO = SI.管理NO
    LEFT JOIN M_SB_港 H_M
     ON H_M.港コード = SI.発地CD
    LEFT JOIN M_仕入売価地域関連 TIIKI
     ON TIIKI.港コード = SI.着地CD
    WHERE
        SI.処理区分 IN (1, 2)
    AND SI.作業形態CD = @in_sagyokeitai
    AND EXISTS (SELECT * FROM STRING_SPLIT(ISNULL(@in_sensya, SI.船社CD), ',') WHERE SI.船社CD = value)
    AND SI.契約期間終了日 >= IIF(@in_tekiyouEndDate_s IS NULL, SI.契約期間終了日, @in_tekiyouEndDate_s)
    AND SI.契約期間終了日 <= IIF(@in_tekiyouEndDate_e IS NULL, SI.契約期間終了日, @in_tekiyouEndDate_e)
    AND EXISTS (SELECT * FROM STRING_SPLIT(ISNULL(@in_hatuti, SI.発地CD), ',') WHERE SI.発地CD = value)
    AND EXISTS (SELECT * FROM STRING_SPLIT(ISNULL(@in_tyakuti, SI.着地CD), ',') WHERE SI.着地CD = value)
    AND EXISTS (SELECT * FROM STRING_SPLIT(ISNULL(@in_seikyusakiCD, SI.請求先CD), ',') WHERE SI.請求先CD = value)
    AND EXISTS (SELECT * FROM STRING_SPLIT(ISNULL(@in_contenaType, SI.原価項目単位CD), ',') WHERE SI.原価項目単位CD = value)
    AND ISNULL(TIIKI.地域コード, '') = IIF(@in_tiiki IS NULL, ISNULL(TIIKI.地域コード, ''), @in_tiiki)
    AND (H_M.国コード IN (SELECT value FROM STRING_SPLIT(ISNULL(@in_kuni, H_M.国コード), ',')))
    AND ISNULL(BAIKA.サーチャージ改定日, '') = IIF(@in_surcharge_date IS NULL, ISNULL(BAIKA.サーチャージ改定日, ''), @in_surcharge_date)

    -- 2024/08/15 Add -Nomoto-S
    AND SI.請求先CD= IIF(@検索請求先CD IS NULL, SI.請求先CD, @検索請求先CD);
    -- 2024/08/15 Add -Nomoto-E

    -- WK_売価タリフの登録（売価）
    INSERT INTO WK_売価タリフ
    SELECT DISTINCT
      @out_run_no AS WK_管理NO 
    , @in_tanto AS 使用ユーザ 
    , '売価タリフ' AS 仕入売価
    , BAIKA.管理NO
    , BAIKA.契約期間開始日
    , BAIKA.契約期間終了日
    , BAIKA.発地CD
    , BAIKA.着地CD
    --2024.6.25 Add-Nomoto-S
    , BAIKA.Freight区分
    --2024.6.25 Add-Nomoto-E
    , BAIKA.船社CD
    , BAIKA.ルートCD
    , BAIKA.請求先CD
    , BAIKA.BASEFREIGHT通貨CD
    , BAIKA.原価項目単位CD
    , BAIKA.BASEFREIGHT単価
    , BAIKA.GRI通貨CD
    , BAIKA.GRI単価
    , BAIKA.DOCFEE通貨CD 
    , BAIKA.DOCFEE原価CD 
    , BAIKA.DOCFEE単価
    , BAIKA.[DOCFEE※通貨CD] AS DOCFEE_通貨CD
    , BAIKA.[DOCFEE※原価CD] AS DOCFEE_原価CD
    , BAIKA.[DOCFEE※単価] AS DOCFEE_単価
    , BAIKA.THC通貨CD
    , BAIKA.THC原価CD
    , BAIKA.THC単価
    , BAIKA.LSS通貨CD
    , BAIKA.LSS原価CD
    , BAIKA.LSS単価
    , BAIKA.FAF通貨CD
    , BAIKA.FAF原価CD
    , BAIKA.FAF単価
    , BAIKA.YAS通貨CD
    , BAIKA.YAS原価CD
    , BAIKA.YAS単価
    , BAIKA.EBS通貨CD
    , BAIKA.EBS原価CD
    , BAIKA.EBS単価
    , BAIKA.CIC通貨CD
    , BAIKA.CIC原価CD
    , BAIKA.CIC単価
    , BAIKA.EMC通貨CD
    , BAIKA.EMC原価CD
    , BAIKA.EMC単価
    , BAIKA.PCS通貨CD
    , BAIKA.PCS原価CD
    , BAIKA.PCS単価
    , BAIKA.OBS通貨CD
    , BAIKA.OBS原価CD
    , BAIKA.OBS単価
    , BAIKA.PSF通貨CD
    , BAIKA.PSF原価CD
    , BAIKA.PSF単価
    , BAIKA.PSS通貨CD
    , BAIKA.PSS原価CD
    , BAIKA.PSS単価
    , BAIKA.SEALFEE通貨CD
    , BAIKA.SEALFEE原価CD
    , BAIKA.SEALFEE単価
    , BAIKA.CML通貨CD
    , BAIKA.CML原価CD
    , BAIKA.CML単価
    , BAIKA.AMS通貨CD
    , BAIKA.AMS原価CD
    , BAIKA.AMS単価
    , BAIKA.EFF通貨CD
    , BAIKA.EFF原価CD
    , BAIKA.EFF単価
    , BAIKA.CAF通貨CD
    , BAIKA.CAF原価CD
    , BAIKA.CAF単価
    , BAIKA.CRC通貨CD
    , BAIKA.CRC原価CD
    , BAIKA.CRC単価
    , BAIKA.T_S通貨CD
    , BAIKA.T_S原価CD
    , BAIKA.T_S単価
    , BAIKA.ADDITIONAL通貨CD
    , BAIKA.ADDITIONAL原価CD
    , BAIKA.ADDITIONAL単価
    , BAIKA.HDS通貨CD
    , BAIKA.HDS原価CD
    , BAIKA.HDS単価
    , BAIKA.[D_O交換費用※通貨CD] AS D_O交換費用_通貨CD
    , BAIKA.[D_O交換費用※原価CD] AS D_O交換費用_原価CD
    , BAIKA.[D_O交換費用※単価] AS D_O交換費用_単価
    , BAIKA.[D_OFEE※通貨CD] AS D_OFEE_通貨CD
    , BAIKA.[D_OFEE※原価CD] AS D_OFEE_原価CD
    , BAIKA.[D_OFEE※単価] AS D_OFEE_単価
    , BAIKA.CFSCHG通貨CD
    , BAIKA.CFSCHG原価CD
    , BAIKA.CFSCHG単価
    , BAIKA.DRS通貨CD
    , BAIKA.DRS原価CD
    , BAIKA.DRS単価
    , BAIKA.HDC通貨CD
    , BAIKA.HDC原価CD
    , BAIKA.HDC単価
    , BAIKA.搬出料通貨CD
    , BAIKA.搬出料原価CD
    , BAIKA.搬出料単価
    , BAIKA.[EMC※通貨CD]
    , BAIKA.[EMC※原価CD]
    , BAIKA.[EMC※単価]
    , BAIKA.FAF_YAS_EBS通貨CD
    , BAIKA.FAF_YAS_EBS原価CD
    , BAIKA.FAF_YAS_EBS単価
    , BAIKA.SPCG通貨CD
    , BAIKA.SPCG原価CD
    , BAIKA.SPCG単価
    , BAIKA.予備4通貨CD
    , BAIKA.予備4原価CD
    , BAIKA.予備4単価
    , BAIKA.予備5通貨CD
    , BAIKA.予備5原価CD
    , BAIKA.予備5単価
    , BAIKA.予備6通貨CD
    , BAIKA.予備6原価CD
    , BAIKA.予備6単価
    , BAIKA.予備7通貨CD
    , BAIKA.予備7原価CD
    , BAIKA.予備7単価
    , BAIKA.予備8通貨CD
    , BAIKA.予備8原価CD
    , BAIKA.予備8単価
    , BAIKA.予備9通貨CD
    , BAIKA.予備9原価CD
    , BAIKA.予備9単価
    , BAIKA.予備10通貨CD
    , BAIKA.予備10原価CD
    , BAIKA.予備10単価
    , BAIKA.予備11通貨CD
    , BAIKA.予備11原価CD
    , BAIKA.予備11単価
    , BAIKA.FREETIME
    , BAIKA.FREETIME備考
    , BAIKA.サーチャージ改定日 AS サーチャージ改定日
    , BAIKA.TTS通貨CD
    , BAIKA.TTS単価
    , BAIKA.備考
    , BAIKA.契約期間終了日 AS 契約期間終了日_検索用
    , CASE WHEN R_BIKA.管理NO IS NULL
        THEN BAIKA.GRI単価
        ELSE R_BIKA.GRI単価
      END AS 過去GRI単価
    , CASE WHEN R_BIKA.管理NO IS NULL
        THEN BAIKA.DOCFEE単価
        ELSE R_BIKA.DOCFEE単価
      END AS 過去DOCFEE単価
    , CASE WHEN R_BIKA.管理NO IS NULL 
        THEN BAIKA.[DOCFEE※単価]  
        ELSE R_BIKA.[DOCFEE※単価]  
      END AS 過去DOCFEE_単価                                        
    , CASE WHEN R_BIKA.管理NO IS NULL 
        THEN BAIKA.THC単価 
        ELSE R_BIKA.THC単価
      END AS 過去THC単価
    , CASE WHEN R_BIKA.管理NO IS NULL 
        THEN BAIKA.LSS単価 
        ELSE R_BIKA.LSS単価 
      END AS 過去LSS単価
    , CASE WHEN R_BIKA.管理NO IS NULL 
        THEN BAIKA.FAF単価 
        ELSE R_BIKA.FAF単価 
      END AS 過去FAF単価
    , CASE WHEN R_BIKA.管理NO IS NULL 
        THEN BAIKA.YAS単価 
        ELSE R_BIKA.YAS単価 
      END AS 過去YAS単価
    , CASE WHEN R_BIKA.管理NO IS NULL 
        THEN BAIKA.EBS単価 
        ELSE R_BIKA.EBS単価 
      END AS 過去EBS単価
    , CASE WHEN R_BIKA.管理NO IS NULL 
        THEN BAIKA.CIC単価 
        ELSE R_BIKA.CIC単価 
      END AS 過去CIC単価
    , CASE WHEN R_BIKA.管理NO IS NULL 
        THEN BAIKA.EMC単価  
        ELSE R_BIKA.EMC単価  
      END AS 過去EMC単価
    , CASE WHEN R_BIKA.管理NO IS NULL 
        THEN BAIKA.PCS単価  
        ELSE R_BIKA.PCS単価  
      END AS 過去PCS単価
    , CASE WHEN R_BIKA.管理NO IS NULL 
        THEN BAIKA.OBS単価    
        ELSE R_BIKA.OBS単価    
      END AS 過去OBS単価
    , CASE WHEN R_BIKA.管理NO IS NULL 
        THEN BAIKA.PSF単価    
        ELSE R_BIKA.PSF単価    
      END AS 過去PSF単価
    , CASE WHEN R_BIKA.管理NO IS NULL 
        THEN BAIKA.PSS単価     
        ELSE R_BIKA.PSS単価     
      END AS 過去PSS単価
    , CASE WHEN R_BIKA.管理NO IS NULL 
        THEN BAIKA.SEALFEE単価     
        ELSE R_BIKA.SEALFEE単価     
      END AS 過去SEALFEE単価
    , CASE WHEN R_BIKA.管理NO IS NULL 
        THEN BAIKA.CML単価     
        ELSE R_BIKA.CML単価     
      END AS 過去CML単価
    , CASE WHEN R_BIKA.管理NO IS NULL 
        THEN BAIKA.AMS単価       
        ELSE R_BIKA.AMS単価       
      END AS 過去AMS単価
    , CASE WHEN R_BIKA.管理NO IS NULL 
        THEN BAIKA.EFF単価       
        ELSE R_BIKA.EFF単価       
      END AS 過去EFF単価
    , CASE WHEN R_BIKA.管理NO IS NULL 
        THEN BAIKA.CAF単価       
        ELSE R_BIKA.CAF単価       
      END AS 過去CAF単価
    , CASE WHEN R_BIKA.管理NO IS NULL 
        THEN BAIKA.CRC単価       
        ELSE R_BIKA.CRC単価       
      END AS 過去CRC単価
    , CASE WHEN R_BIKA.管理NO IS NULL 
        THEN BAIKA.T_S単価       
        ELSE R_BIKA.T_S単価       
      END AS 過去T_S単価
    , CASE WHEN R_BIKA.管理NO IS NULL 
        THEN BAIKA.ADDITIONAL単価       
        ELSE R_BIKA.ADDITIONAL単価       
      END AS 過去ADDITIONAL単価
    , CASE WHEN R_BIKA.管理NO IS NULL 
        THEN BAIKA.HDS単価       
        ELSE R_BIKA.HDS単価       
      END AS 過去HDS単価
    , CASE WHEN R_BIKA.管理NO IS NULL 
        THEN BAIKA.[D_O交換費用※単価]       
        ELSE R_BIKA.[D_O交換費用※単価]     
      END AS 過去D_O交換費用_単価
    , CASE WHEN R_BIKA.管理NO IS NULL 
        THEN BAIKA.[D_OFEE※単価]          
        ELSE R_BIKA.[D_OFEE※単価]        
      END AS 過去D_OFEE_単価
    , CASE WHEN R_BIKA.管理NO IS NULL 
        THEN BAIKA.CFSCHG単価          
        ELSE R_BIKA.CFSCHG単価       
      END AS 過去CFSCHG単価
    , CASE WHEN R_BIKA.管理NO IS NULL 
        THEN BAIKA.DRS単価          
        ELSE R_BIKA.DRS単価       
      END AS 過去DRS単価
    , CASE WHEN R_BIKA.管理NO IS NULL 
        THEN BAIKA.HDC単価          
        ELSE R_BIKA.HDC単価       
      END AS 過去HDC単価
    , CASE WHEN R_BIKA.管理NO IS NULL 
        THEN BAIKA.搬出料単価 
        ELSE R_BIKA.搬出料単価 
      END AS 過去搬出料単価
    , CASE WHEN R_BIKA.管理NO IS NULL 
        THEN BAIKA.[EMC※単価] 
        ELSE R_BIKA.[EMC※単価] 
      END AS 過去EMC_単価
    , CASE WHEN R_BIKA.管理NO IS NULL 
        THEN BAIKA.FAF_YAS_EBS単価 
        ELSE R_BIKA.FAF_YAS_EBS単価 
      END AS 過去FAF_YAS_EBS単価
    , CASE WHEN R_BIKA.管理NO IS NULL 
        THEN BAIKA.SPCG単価 
        ELSE R_BIKA.SPCG単価 
      END AS 過去SPCG単価
    , CASE WHEN R_BIKA.管理NO IS NULL 
        THEN BAIKA.予備4単価 
        ELSE R_BIKA.予備4単価 
      END AS 過去予備4単価
    , CASE WHEN R_BIKA.管理NO IS NULL 
        THEN BAIKA.予備5単価 
        ELSE R_BIKA.予備5単価 
      END AS 過去予備5単価
    , CASE WHEN R_BIKA.管理NO IS NULL 
        THEN BAIKA.予備6単価 
        ELSE R_BIKA.予備6単価 
      END AS 過去予備6単価
    , CASE WHEN R_BIKA.管理NO IS NULL 
        THEN BAIKA.予備7単価 
        ELSE R_BIKA.予備7単価 
      END AS 過去予備7単価
    , CASE WHEN R_BIKA.管理NO IS NULL 
        THEN BAIKA.予備8単価 
        ELSE R_BIKA.予備8単価 
      END AS 過去予備8単価
    , CASE WHEN R_BIKA.管理NO IS NULL 
        THEN BAIKA.予備9単価 
        ELSE R_BIKA.予備9単価 
      END AS 過去予備9単価
    , CASE WHEN R_BIKA.管理NO IS NULL 
        THEN BAIKA.予備10単価 
        ELSE R_BIKA.予備10単価 
      END AS 過去予備10単価
    , CASE WHEN R_BIKA.管理NO IS NULL 
        THEN BAIKA.予備11単価 
        ELSE R_BIKA.予備11単価 
      END AS 過去予備11単価
    , BAIKA.作業形態CD
	, BAIKA.合計概算 AS 合計概算
	, BAIKA.粗利 AS 粗利
	, BAIKA.粗利率 AS 粗利率
    , NULL
    , NULL
    FROM
      T_売価情報 BAIKA 
    LEFT JOIN #TEMP_BAIKA_HISTORY V_REV1
     ON V_REV1.管理NO = BAIKA.管理NO
    LEFT JOIN #TEMP_BAIKA_HISTORY V_REV2
     ON V_REV2.ルートCD = V_REV1.ルートCD
    AND V_REV2.船社CD = V_REV1.船社CD
    AND V_REV2.発地CD = V_REV1.発地CD
    AND V_REV2.着地CD = V_REV1.着地CD
    AND V_REV2.請求先CD = V_REV1.請求先CD
    AND V_REV2.原価項目単位CD = V_REV1.原価項目単位CD
    AND V_REV2.作業形態CD = V_REV1.作業形態CD
    AND V_REV2.履歴 = V_REV1.履歴 + 1
    LEFT JOIN T_売価情報 R_BIKA 
      ON R_BIKA.管理NO = V_REV2.管理NO
    LEFT JOIN M_SB_港 H_M
      ON H_M.港コード = BAIKA.発地CD
    LEFT JOIN M_仕入売価地域関連 TIIKI
      ON TIIKI.港コード = BAIKA.着地CD
    WHERE
        BAIKA.作業形態CD = @in_sagyokeitai
    AND EXISTS (SELECT * FROM STRING_SPLIT(ISNULL(@in_sensya, BAIKA.船社CD), ',') WHERE BAIKA.船社CD = value )
    AND BAIKA.契約期間終了日 >= IIF(@in_tekiyouEndDate_s IS NULL,  BAIKA.契約期間終了日, @in_tekiyouEndDate_s)
    AND BAIKA.契約期間終了日 <= IIF(@in_tekiyouEndDate_e IS NULL,  BAIKA.契約期間終了日, @in_tekiyouEndDate_e)
    AND EXISTS (SELECT * FROM STRING_SPLIT(ISNULL(@in_hatuti, BAIKA.発地CD), ',') WHERE BAIKA.発地CD = value )
    AND EXISTS (SELECT * FROM STRING_SPLIT(ISNULL(@in_tyakuti, BAIKA.着地CD), ',') WHERE BAIKA.着地CD = value )
    AND EXISTS (SELECT * FROM STRING_SPLIT(ISNULL(@in_seikyusakiCD, BAIKA.請求先CD), ',') WHERE BAIKA.請求先CD = value )
    AND EXISTS (SELECT * FROM STRING_SPLIT(ISNULL(@in_contenaType, BAIKA.原価項目単位CD), ',') WHERE BAIKA.原価項目単位CD = value )
    AND ISNULL(TIIKI.地域コード,'') = IIF(@in_tiiki IS NULL, ISNULL(TIIKI.地域コード,''), @in_tiiki)
    AND EXISTS (SELECT * FROM STRING_SPLIT(ISNULL(@in_kuni, H_M.国コード), ',') WHERE H_M.国コード = value )
    AND ISNULL(BAIKA.サーチャージ改定日, '') = IIF(@in_surcharge_date IS NULL, ISNULL(BAIKA.サーチャージ改定日, ''), @in_surcharge_date)

    -- 2024/08/15 Add -Nomoto-S
    AND BAIKA.請求先CD= IIF(@検索請求先CD IS NULL, BAIKA.請求先CD, @検索請求先CD);
    -- 2024/08/15 Add -Nomoto-E

    
    SET @out_return = 1;  -- 正常終了
  END TRY  
  BEGIN CATCH 
    SET @out_return = 0;  -- 異常終了
    SET @out_message = ERROR_MESSAGE();
  END CATCH;
END;
GO
