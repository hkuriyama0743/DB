USE [testfg]
GO

/****** Object:  StoredProcedure [dbo].[SIIREKANRI_SIIRETOUROKU]    Script Date: 2026/02/28 11:14:38 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO


CREATE PROCEDURE [dbo].[SIIREKANRI_SIIRETOUROKU]
  @editdata_jsonstring NVARCHAR(MAX)
, @adddata_jsonstring NVARCHAR(MAX)
, @in_tanto NVARCHAR(500)
, @in_haitaDate DATETIME
, @out_keiyakuStartDate date OUTPUT
, @out_keiyakuEndDate date OUTPUT
, @out_hatuti NVARCHAR(5) OUTPUT
, @out_tyakuti NVARCHAR(5) OUTPUT
, @out_sensya NVARCHAR(3) OUTPUT
, @out_rute  NVARCHAR(5) OUTPUT
, @out_seikyusaki NVARCHAR(9) OUTPUT
, @out_kontenaType NVARCHAR(4) OUTPUT
, @out_seiyaku5 NVARCHAR(50) OUTPUT
, @out_sagyoukeitai NVARCHAR(4) OUTPUT
, @out_freightkbn NVARCHAR(2) OUTPUT -- 一意エラー対応 2026.2.27
, @out_return BIT OUTPUT
, @out_message NVARCHAR(MAX) OUTPUT
AS
BEGIN
  BEGIN TRY
    -- 一時テーブル( #TEMP_UPD_JSON)定義

    IF OBJECT_ID(N'tempdb.. #TEMP_UPD_JSON', N'U') IS NOT NULL
      DROP TABLE  #TEMP_UPD_JSON;
    CREATE TABLE  #TEMP_UPD_JSON
    ( 
      [管理NO] NVARCHAR(36)
    , [処理区分] NVARCHAR(1)
    , [成約NO] NVARCHAR(12)
    , [行NO] NVARCHAR(2)
    , [請求先CD] NVARCHAR(9)
    , [契約期間開始日] DATETIME
    , [契約期間終了日] DATETIME
    , [原価項目通貨CD] NVARCHAR(4)
    , [原価項目単位CD] NVARCHAR(4)
    , [原価項目単価] DECIMAL(12, 0)
    , [発地CD] NVARCHAR(5)
    , [船社CD] NVARCHAR(3)
    , [ルートCD] NVARCHAR(5)
    , [着地CD] NVARCHAR(5)
    , [DOCFEE通貨CD] NVARCHAR(4)
    , [DOCFEE原価CD] NVARCHAR(4)
    , [DOCFEE単価] DECIMAL(12, 0)
    , [DOCFEE_通貨CD] NVARCHAR(4)
    , [DOCFEE_原価CD] NVARCHAR(4)
    , [DOCFEE_単価] DECIMAL(12, 0)
    , [THC通貨CD] NVARCHAR(4)
    , [THC原価CD] NVARCHAR(4)
    , [THC単価] DECIMAL(12, 0)
    , [LSS通貨CD] NVARCHAR(4)
    , [LSS原価CD] NVARCHAR(4)
    , [LSS単価] DECIMAL(12, 0)
    , [FAF通貨CD] NVARCHAR(4)
    , [FAF原価CD] NVARCHAR(4)
    , [FAF単価] DECIMAL(12, 0)
    , [YAS通貨CD] NVARCHAR(4)
    , [YAS原価CD] NVARCHAR(4)
    , [YAS単価] DECIMAL(12, 0)
    , [EBS通貨CD] NVARCHAR(4)
    , [EBS原価CD] NVARCHAR(4)
    , [EBS単価] DECIMAL(12, 0)
    , [CIC通貨CD] NVARCHAR(4)
    , [CIC原価CD] NVARCHAR(4)
    , [CIC単価] DECIMAL(12, 0)
    , [EMC通貨CD] NVARCHAR(4)
    , [EMC原価CD] NVARCHAR(4)
    , [EMC単価] DECIMAL(12, 0)
    , [PCS通貨CD] NVARCHAR(4)
    , [PCS原価CD] NVARCHAR(4)
    , [PCS単価] DECIMAL(12, 0)
    , [OBS通貨CD] NVARCHAR(4)
    , [OBS原価CD] NVARCHAR(4)
    , [OBS単価] DECIMAL(12, 0)
    , [PSF通貨CD] NVARCHAR(4)
    , [PSF原価CD] NVARCHAR(4)
    , [PSF単価] DECIMAL(12, 0)
    , [PSS通貨CD] NVARCHAR(4)
    , [PSS原価CD] NVARCHAR(4)
    , [PSS単価] DECIMAL(12, 0)
    , [SEALFEE通貨CD] NVARCHAR(4)
    , [SEALFEE原価CD] NVARCHAR(4)
    , [SEALFEE単価] DECIMAL(12, 0)
    , [CML通貨CD] NVARCHAR(4)
    , [CML原価CD] NVARCHAR(4)
    , [CML単価] DECIMAL(12, 0)
    , [AMS通貨CD] NVARCHAR(4)
    , [AMS原価CD] NVARCHAR(4)
    , [AMS単価] DECIMAL(12, 0)
    , [EFF通貨CD] NVARCHAR(4)
    , [EFF原価CD] NVARCHAR(4)
    , [EFF単価] DECIMAL(12, 0)
    , [CAF通貨CD] NVARCHAR(4)
    , [CAF原価CD] NVARCHAR(4)
    , [CAF単価] DECIMAL(12, 0)
    , [CRC通貨CD] NVARCHAR(4)
    , [CRC原価CD] NVARCHAR(4)
    , [CRC単価] DECIMAL(12, 0)
    , [T_S通貨CD] NVARCHAR(4)
    , [T_S原価CD] NVARCHAR(4)
    , [T_S単価] DECIMAL(12, 0)
    , [ADDITIONAL通貨CD] NVARCHAR(4)
    , [ADDITIONAL原価CD] NVARCHAR(4)
    , [ADDITIONAL単価] DECIMAL(12, 0)
    , [HDS通貨CD] NVARCHAR(4)
    , [HDS原価CD] NVARCHAR(4)
    , [HDS単価] DECIMAL(12, 0)
    , [D_O交換費用※通貨CD] NVARCHAR(4)
    , [D_O交換費用※原価CD] NVARCHAR(4)
    , [D_O交換費用※単価] DECIMAL(12, 0)
	, [EMC※通貨CD] NVARCHAR(4)
    , [EMC※原価CD] NVARCHAR(4)
    , [EMC※単価] DECIMAL(12, 0)
	, [FAF_YAS_EBS通貨CD] NVARCHAR(4)
    , [FAF_YAS_EBS原価CD] NVARCHAR(4)
    , [FAF_YAS_EBS単価] DECIMAL(12, 0)
	, [SPCG通貨CD] NVARCHAR(4)
    , [SPCG原価CD] NVARCHAR(4)
    , [SPCG単価] DECIMAL(12, 0)
	, [予備4通貨CD] NVARCHAR(4)
    , [予備4原価CD] NVARCHAR(4)
    , [予備4単価] DECIMAL(12, 0)
	, [予備5通貨CD] NVARCHAR(4)
    , [予備5原価CD] NVARCHAR(4)
    , [予備5単価] DECIMAL(12, 0)
	, [予備6通貨CD] NVARCHAR(4)
    , [予備6原価CD] NVARCHAR(4)
    , [予備6単価] DECIMAL(12, 0)
	, [予備7通貨CD] NVARCHAR(4)
    , [予備7原価CD] NVARCHAR(4)
    , [予備7単価] DECIMAL(12, 0)
	, [予備8通貨CD] NVARCHAR(4)
    , [予備8原価CD] NVARCHAR(4)
    , [予備8単価] DECIMAL(12, 0)
	, [予備9通貨CD] NVARCHAR(4)
    , [予備9原価CD] NVARCHAR(4)
    , [予備9単価] DECIMAL(12, 0)
	, [予備10通貨CD] NVARCHAR(4)
    , [予備10原価CD] NVARCHAR(4)
    , [予備10単価] DECIMAL(12, 0)
	, [予備11通貨CD] NVARCHAR(4)
    , [予備11原価CD] NVARCHAR(4)
    , [予備11単価] DECIMAL(12, 0)
    , [成約先状況1] NVARCHAR(50)
    , [成約先状況2] NVARCHAR(50)
    , [成約先状況3] NVARCHAR(50)
    , [成約先状況4] NVARCHAR(50)
    , [成約先状況5] NVARCHAR(50)
    , FREETIME NVARCHAR(10)
    , [FREETIME備考] NVARCHAR(100)
    , [備考] NVARCHAR(100)
	, [Freight区分] NVARCHAR(2) --20240624ueda追加
    , [連携状態FLG] NVARCHAR(1)
    );
    -- 一時テーブルに更新用JSONデータ展開
    INSERT INTO  #TEMP_UPD_JSON
    SELECT
      [管理NO]
    , [処理区分]
    , [成約NO]
    , [行NO]
    , [請求先CD]
    -- 日付⇒Jsonはシリアル値で渡される為、シリアル値を変換が必要
    -- ExcelとSQLServerでは、シリアル値の基準値にズレがあるため、-2としている。
    , CONVERT(DATE, CONVERT(DATETIME, [契約期間開始日] - 2)) AS [契約期間開始日]        -- 契約期間開始日
    , CONVERT(DATE, CONVERT(DATETIME, [契約期間終了日] - 2)) AS [契約期間終了日]        -- 契約期間終了日
    , [原価項目通貨CD]
    , [原価項目単位CD]
    , [原価項目単価]
    , [発地CD]
    , [船社CD]
    , [ルートCD]
    , [着地CD]
    , [DOCFEE通貨CD]
    , [DOCFEE原価CD]
    , [DOCFEE単価]
    , [DOCFEE_通貨CD]
    , [DOCFEE_原価CD]
    , [DOCFEE_単価]
    , [THC通貨CD]
    , [THC原価CD]
    , [THC単価]
    , [LSS通貨CD]
    , [LSS原価CD]
    , [LSS単価]
    , [FAF通貨CD]
    , [FAF原価CD]
    , [FAF単価]
    , [YAS通貨CD]
    , [YAS原価CD]
    , [YAS単価]
    , [EBS通貨CD]
    , [EBS原価CD]
    , [EBS単価]
    , [CIC通貨CD]
    , [CIC原価CD]
    , [CIC単価]
    , [EMC通貨CD]
    , [EMC原価CD]
    , [EMC単価]
    , [PCS通貨CD]
    , [PCS原価CD]
    , [PCS単価]
    , [OBS通貨CD]
    , [OBS原価CD]
    , [OBS単価]
    , [PSF通貨CD]
    , [PSF原価CD]
    , [PSF単価]
    , [PSS通貨CD]
    , [PSS原価CD]
    , [PSS単価]
    , [SEALFEE通貨CD]
    , [SEALFEE原価CD]
    , [SEALFEE単価]
    , [CML通貨CD]
    , [CML原価CD]
    , [CML単価]
    , [AMS通貨CD]
    , [AMS原価CD]
    , [AMS単価]
    , [EFF通貨CD]
    , [EFF原価CD]
    , [EFF単価]
    , [CAF通貨CD]
    , [CAF原価CD]
    , [CAF単価]
    , [CRC通貨CD]
    , [CRC原価CD]
    , [CRC単価]
    , [T_S通貨CD]
    , [T_S原価CD]
    , [T_S単価]
    , [ADDITIONAL通貨CD]
    , [ADDITIONAL原価CD]
    , [ADDITIONAL単価]
    , [HDS通貨CD]
    , [HDS原価CD]
    , [HDS単価]
    , [D_O交換費用※通貨CD]
    , [D_O交換費用※原価CD]
    , [D_O交換費用※単価]
	, [EMC※通貨CD] 
    , [EMC※原価CD] 
    , [EMC※単価]
	, [FAF_YAS_EBS通貨CD] 
    , [FAF_YAS_EBS原価CD] 
    , [FAF_YAS_EBS単価]
	, [SPCG通貨CD] 
    , [SPCG原価CD] 
    , [SPCG単価]
	, [予備4通貨CD] 
    , [予備4原価CD] 
    , [予備4単価]
	, [予備5通貨CD] 
    , [予備5原価CD] 
    , [予備5単価]
	, [予備6通貨CD] 
    , [予備6原価CD] 
    , [予備6単価]
	, [予備7通貨CD] 
    , [予備7原価CD] 
    , [予備7単価]
	, [予備8通貨CD] 
    , [予備8原価CD] 
    , [予備8単価]
	, [予備9通貨CD] 
    , [予備9原価CD] 
    , [予備9単価]
	, [予備10通貨CD]
    , [予備10原価CD]
    , [予備10単価]
	, [予備11通貨CD]
    , [予備11原価CD]
    , [予備11単価]
    , [成約先状況1]
    , [成約先状況2]
    , [成約先状況3]
    , [成約先状況4]
    , [成約先状況5]
    , FREETIME
    , [FREETIME備考]
    , [備考]
	, [Freight区分] --20240624ueda追加
    , [連携状態FLG]
    FROM
      OPENJSON(@editdata_jsonstring)
    WITH
    ( 
      [管理NO] NVARCHAR(36)                       '$."画面_管理NO"'
    , [処理区分] NVARCHAR(1)                      '$."処理区分"'
    , [成約NO] NVARCHAR(12)                       '$."成約NO"'
    , [行NO] NVARCHAR(2)                          '$."行NO"'
    , [請求先CD] NVARCHAR(9)                      '$."請求先CD"'
    , [契約期間開始日] INT                        '$."契約期間開始日"'
    , [契約期間終了日] INT                        '$."契約期間終了日"'
    , [原価項目通貨CD] NVARCHAR(4)                '$."原価項目通貨CD"'
    , [原価項目単位CD] NVARCHAR(4)                '$."原価項目単位CD"'
    , [原価項目単価] DECIMAL(12, 0)               '$."原価項目単価"'
    , [発地CD] NVARCHAR(5)                        '$."発地CD"'
    , [船社CD] NVARCHAR(3)                        '$."船社CD"'
    , [ルートCD] NVARCHAR(5)                      '$."ルートCD"'
    , [着地CD] NVARCHAR(5)                        '$."着地CD"'
    , [DOCFEE通貨CD] NVARCHAR(4)                  '$."DOCFEE通貨CD"'
    , [DOCFEE原価CD] NVARCHAR(4)                  '$."DOCFEE原価CD"'
    , [DOCFEE単価] DECIMAL(12, 0)                 '$."DOCFEE単価"'
    , [DOCFEE_通貨CD] NVARCHAR(4)                 '$."DOCFEE_通貨CD"'
    , [DOCFEE_原価CD] NVARCHAR(4)                 '$."DOCFEE_原価CD"'
    , [DOCFEE_単価] DECIMAL(12, 0)                '$."DOCFEE_単価"'
    , [THC通貨CD] NVARCHAR(4)                     '$."THC通貨CD"'
    , [THC原価CD] NVARCHAR(4)                     '$."THC原価CD"'
    , [THC単価] DECIMAL(12, 0)                    '$."THC単価"'
    , [LSS通貨CD] NVARCHAR(4)                     '$."LSS通貨CD"'
    , [LSS原価CD] NVARCHAR(4)                     '$."LSS原価CD"'
    , [LSS単価] DECIMAL(12, 0)                    '$."LSS単価"'
    , [FAF通貨CD] NVARCHAR(4)                     '$."FAF通貨CD"'
    , [FAF原価CD] NVARCHAR(4)                     '$."FAF原価CD"'
    , [FAF単価] DECIMAL(12, 0)                    '$."FAF単価"'
    , [YAS通貨CD] NVARCHAR(4)                     '$."YAS通貨CD"'
    , [YAS原価CD] NVARCHAR(4)                     '$."YAS原価CD"'
    , [YAS単価] DECIMAL(12, 0)                    '$."YAS単価"'
    , [EBS通貨CD] NVARCHAR(4)                     '$."EBS通貨CD"'
    , [EBS原価CD] NVARCHAR(4)                     '$."EBS原価CD"'
    , [EBS単価] DECIMAL(12, 0)                    '$."EBS単価"'
    , [CIC通貨CD] NVARCHAR(4)                     '$."CIC通貨CD"'
    , [CIC原価CD] NVARCHAR(4)                     '$."CIC原価CD"'
    , [CIC単価] DECIMAL(12, 0)                    '$."CIC単価"'
    , [EMC通貨CD] NVARCHAR(4)                     '$."EMC通貨CD"'
    , [EMC原価CD] NVARCHAR(4)                     '$."EMC原価CD"'
    , [EMC単価] DECIMAL(12, 0)                    '$."EMC単価"'
    , [PCS通貨CD] NVARCHAR(4)                     '$."PCS通貨CD"'
    , [PCS原価CD] NVARCHAR(4)                     '$."PCS原価CD"'
    , [PCS単価] DECIMAL(12, 0)                    '$."PCS単価"'
    , [OBS通貨CD] NVARCHAR(4)                     '$."OBS通貨CD"'
    , [OBS原価CD] NVARCHAR(4)                     '$."OBS原価CD"'
    , [OBS単価] DECIMAL(12, 0)                    '$."OBS単価"'
    , [PSF通貨CD] NVARCHAR(4)                     '$."PSF通貨CD"'
    , [PSF原価CD] NVARCHAR(4)                     '$."PSF原価CD"'
    , [PSF単価] DECIMAL(12, 0)                    '$."PSF単価"'
    , [PSS通貨CD] NVARCHAR(4)                     '$."PSS通貨CD"'
    , [PSS原価CD] NVARCHAR(4)                     '$."PSS原価CD"'
    , [PSS単価] DECIMAL(12, 0)                    '$."PSS単価"'
    , [SEALFEE通貨CD] NVARCHAR(4)                 '$."SEALFEE通貨CD"'
    , [SEALFEE原価CD] NVARCHAR(4)                 '$."SEALFEE原価CD"'
    , [SEALFEE単価] DECIMAL(12, 0)                '$."SEALFEE単価"'
    , [CML通貨CD] NVARCHAR(4)                     '$."CML通貨CD"'
    , [CML原価CD] NVARCHAR(4)                     '$."CML原価CD"'
    , [CML単価] DECIMAL(12, 0)                    '$."CML単価"'
    , [AMS通貨CD] NVARCHAR(4)                     '$."AMS通貨CD"'
    , [AMS原価CD] NVARCHAR(4)                     '$."AMS原価CD"'
    , [AMS単価] DECIMAL(12, 0)                    '$."AMS単価"'
    , [EFF通貨CD] NVARCHAR(4)                     '$."EFF通貨CD"'
    , [EFF原価CD] NVARCHAR(4)                     '$."EFF原価CD"'
    , [EFF単価] DECIMAL(12, 0)                    '$."EFF単価"'
    , [CAF通貨CD] NVARCHAR(4)                     '$."CAF通貨CD"'
    , [CAF原価CD] NVARCHAR(4)                     '$."CAF原価CD"'
    , [CAF単価] DECIMAL(12, 0)                    '$."CAF単価"'
    , [CRC通貨CD] NVARCHAR(4)                     '$."CRC通貨CD"'
    , [CRC原価CD] NVARCHAR(4)                     '$."CRC原価CD"'
    , [CRC単価] DECIMAL(12, 0)                    '$."CRC単価"'
    , [T_S通貨CD] NVARCHAR(4)                     '$."T_S通貨CD"'
    , [T_S原価CD] NVARCHAR(4)                     '$."T_S原価CD"'
    , [T_S単価] DECIMAL(12, 0)                    '$."T_S単価"'
    , [ADDITIONAL通貨CD] NVARCHAR(4)              '$."ADDITIONAL通貨CD"'
    , [ADDITIONAL原価CD] NVARCHAR(4)              '$."ADDITIONAL原価CD"'
    , [ADDITIONAL単価] DECIMAL(12, 0)             '$."ADDITIONAL単価"'
    , [HDS通貨CD] NVARCHAR(4)                     '$."HDS通貨CD"'
    , [HDS原価CD] NVARCHAR(4)                     '$."HDS原価CD"'
    , [HDS単価] DECIMAL(12, 0)                    '$."HDS単価"'
    , [D_O交換費用※通貨CD] NVARCHAR(4)           '$."D_O交換費用_通貨CD"'
    , [D_O交換費用※原価CD] NVARCHAR(4)           '$."D_O交換費用_原価CD"'
    , [D_O交換費用※単価] DECIMAL(12, 0)          '$."D_O交換費用_単価"'
	, [EMC※通貨CD] NVARCHAR(4)                   '$."EMC_通貨CD"'
    , [EMC※原価CD] NVARCHAR(4)                   '$."EMC_原価CD"'
    , [EMC※単価] DECIMAL(12, 0)				  '$."EMC_単価"'
	, [FAF_YAS_EBS通貨CD] NVARCHAR(4)			  '$."FAF_YAS_EBS通貨CD"'
    , [FAF_YAS_EBS原価CD] NVARCHAR(4)			  '$."FAF_YAS_EBS原価CD"'
    , [FAF_YAS_EBS単価] DECIMAL(12, 0)			  '$."FAF_YAS_EBS単価"'
	, [SPCG通貨CD] NVARCHAR(4)					  '$."SPCG通貨CD"'
    , [SPCG原価CD] NVARCHAR(4)					  '$."SPCG原価CD"'
    , [SPCG単価] DECIMAL(12, 0)				  '$."SPCG単価"'
	, [予備4通貨CD] NVARCHAR(4)					  '$."予備4通貨CD"'
    , [予備4原価CD] NVARCHAR(4)					  '$."予備4原価CD"'
    , [予備4単価] DECIMAL(12, 0)				  '$."予備4単価"'
	, [予備5通貨CD] NVARCHAR(4)					  '$."予備5通貨CD"'
    , [予備5原価CD] NVARCHAR(4)					  '$."予備5原価CD"'
    , [予備5単価] DECIMAL(12, 0)				  '$."予備5単価"'
	, [予備6通貨CD] NVARCHAR(4)					  '$."予備6通貨CD"'
    , [予備6原価CD] NVARCHAR(4)					  '$."予備6原価CD"'
    , [予備6単価] DECIMAL(12, 0)				  '$."予備6単価"'
	, [予備7通貨CD] NVARCHAR(4)					  '$."予備7通貨CD"'
    , [予備7原価CD] NVARCHAR(4)					  '$."予備7原価CD"'
    , [予備7単価] DECIMAL(12, 0)				  '$."予備7単価"'
	, [予備8通貨CD] NVARCHAR(4)					  '$."予備8通貨CD"'
    , [予備8原価CD] NVARCHAR(4)					  '$."予備8原価CD"'
    , [予備8単価] DECIMAL(12, 0)				  '$."予備8単価"'
	, [予備9通貨CD] NVARCHAR(4)					  '$."予備9通貨CD"'
    , [予備9原価CD] NVARCHAR(4)					  '$."予備9原価CD"'
    , [予備9単価] DECIMAL(12, 0)				  '$."予備9単価"'
	, [予備10通貨CD] NVARCHAR(4)				  '$."予備10通貨CD"'
    , [予備10原価CD] NVARCHAR(4)				  '$."予備10原価CD"'
    , [予備10単価] DECIMAL(12, 0)				  '$."予備10単価"'
	, [予備11通貨CD] NVARCHAR(4)				  '$."予備11通貨CD"'
    , [予備11原価CD] NVARCHAR(4)				  '$."予備11原価CD"'
    , [予備11単価] DECIMAL(12, 0)				  '$."予備11単価"'
    , [成約先状況1] NVARCHAR(50)                  '$."成約先状況1"'
    , [成約先状況2] NVARCHAR(50)                  '$."成約先状況2"'
    , [成約先状況3] NVARCHAR(50)                  '$."成約先状況3"'
    , [成約先状況4] NVARCHAR(50)                  '$."成約先状況4"'
    , [成約先状況5] NVARCHAR(50)                  '$."成約先状況5"'
    , FREETIME NVARCHAR(10)                       '$."FREETIME"'
    , [FREETIME備考] NVARCHAR(100)                '$."FREETIME備考"'
    , [備考] NVARCHAR(100)                        '$."備考"'
    , [Freight区分] NVARCHAR(2)                   '$."Freight区分"' --20240624ueda追加
    , [連携状態FLG] NVARCHAR(1)                   '$."連携状態FLG"'
    ) js;

    -- 一時テーブル( #TEMP_ADD_JSON)定義
    IF OBJECT_ID(N'tempdb.. #TEMP_ADD_JSON', N'U') IS NOT NULL
      DROP TABLE  #TEMP_ADD_JSON;
    CREATE TABLE  #TEMP_ADD_JSON
    ( 
      [管理NO] NVARCHAR(36)
    , [処理区分] NVARCHAR(1)
    , [成約NO] NVARCHAR(12)
    , [行NO] NVARCHAR(2)
    , [請求先CD] NVARCHAR(9)
    , [契約期間開始日] DATETIME
    , [契約期間終了日] DATETIME
    , [原価項目通貨CD] NVARCHAR(4)
    , [原価項目単位CD] NVARCHAR(4)
    , [原価項目単価] DECIMAL(12, 0)
    , [発地CD] NVARCHAR(5)
    , [船社CD] NVARCHAR(3)
    , [ルートCD] NVARCHAR(5)
    , [着地CD] NVARCHAR(5)
    , [DOCFEE通貨CD] NVARCHAR(4)
    , [DOCFEE原価CD] NVARCHAR(4)
    , [DOCFEE単価] DECIMAL(12, 0)
    , [DOCFEE_通貨CD] NVARCHAR(4)
    , [DOCFEE_原価CD] NVARCHAR(4)
    , [DOCFEE_単価] DECIMAL(12, 0)
    , [THC通貨CD] NVARCHAR(4)
    , [THC原価CD] NVARCHAR(4)
    , [THC単価] DECIMAL(12, 0)
    , [LSS通貨CD] NVARCHAR(4)
    , [LSS原価CD] NVARCHAR(4)
    , [LSS単価] DECIMAL(12, 0)
    , [FAF通貨CD] NVARCHAR(4)
    , [FAF原価CD] NVARCHAR(4)
    , [FAF単価] DECIMAL(12, 0)
    , [YAS通貨CD] NVARCHAR(4)
    , [YAS原価CD] NVARCHAR(4)
    , [YAS単価] DECIMAL(12, 0)
    , [EBS通貨CD] NVARCHAR(4)
    , [EBS原価CD] NVARCHAR(4)
    , [EBS単価] DECIMAL(12, 0)
    , [CIC通貨CD] NVARCHAR(4)
    , [CIC原価CD] NVARCHAR(4)
    , [CIC単価] DECIMAL(12, 0)
    , [EMC通貨CD] NVARCHAR(4)
    , [EMC原価CD] NVARCHAR(4)
    , [EMC単価] DECIMAL(12, 0)
    , [PCS通貨CD] NVARCHAR(4)
    , [PCS原価CD] NVARCHAR(4)
    , [PCS単価] DECIMAL(12, 0)
    , [OBS通貨CD] NVARCHAR(4)
    , [OBS原価CD] NVARCHAR(4)
    , [OBS単価] DECIMAL(12, 0)
    , [PSF通貨CD] NVARCHAR(4)
    , [PSF原価CD] NVARCHAR(4)
    , [PSF単価] DECIMAL(12, 0)
    , [PSS通貨CD] NVARCHAR(4)
    , [PSS原価CD] NVARCHAR(4)
    , [PSS単価] DECIMAL(12, 0)
    , [SEALFEE通貨CD] NVARCHAR(4)
    , [SEALFEE原価CD] NVARCHAR(4)
    , [SEALFEE単価] DECIMAL(12, 0)
    , [CML通貨CD] NVARCHAR(4)
    , [CML原価CD] NVARCHAR(4)
    , [CML単価] DECIMAL(12, 0)
    , [AMS通貨CD] NVARCHAR(4)
    , [AMS原価CD] NVARCHAR(4)
    , [AMS単価] DECIMAL(12, 0)
    , [EFF通貨CD] NVARCHAR(4)
    , [EFF原価CD] NVARCHAR(4)
    , [EFF単価] DECIMAL(12, 0)
    , [CAF通貨CD] NVARCHAR(4)
    , [CAF原価CD] NVARCHAR(4)
    , [CAF単価] DECIMAL(12, 0)
    , [CRC通貨CD] NVARCHAR(4)
    , [CRC原価CD] NVARCHAR(4)
    , [CRC単価] DECIMAL(12, 0)
    , [T_S通貨CD] NVARCHAR(4)
    , [T_S原価CD] NVARCHAR(4)
    , [T_S単価] DECIMAL(12, 0)
    , [ADDITIONAL通貨CD] NVARCHAR(4)
    , [ADDITIONAL原価CD] NVARCHAR(4)
    , [ADDITIONAL単価] DECIMAL(12, 0)
    , [HDS通貨CD] NVARCHAR(4)
    , [HDS原価CD] NVARCHAR(4)
    , [HDS単価] DECIMAL(12, 0)
    , [D_O交換費用※通貨CD] NVARCHAR(4)
    , [D_O交換費用※原価CD] NVARCHAR(4)
    , [D_O交換費用※単価] DECIMAL(12, 0)
	, [EMC※通貨CD] NVARCHAR(4)
    , [EMC※原価CD] NVARCHAR(4)
    , [EMC※単価] DECIMAL(12, 0)
	, [FAF_YAS_EBS通貨CD] NVARCHAR(4)
    , [FAF_YAS_EBS原価CD] NVARCHAR(4)
    , [FAF_YAS_EBS単価] DECIMAL(12, 0)
	, [SPCG通貨CD] NVARCHAR(4)
    , [SPCG原価CD] NVARCHAR(4)
    , [SPCG単価] DECIMAL(12, 0)
	, [予備4通貨CD] NVARCHAR(4)
    , [予備4原価CD] NVARCHAR(4)
    , [予備4単価] DECIMAL(12, 0)
	, [予備5通貨CD] NVARCHAR(4)
    , [予備5原価CD] NVARCHAR(4)
    , [予備5単価] DECIMAL(12, 0)
	, [予備6通貨CD] NVARCHAR(4)
    , [予備6原価CD] NVARCHAR(4)
    , [予備6単価] DECIMAL(12, 0)
	, [予備7通貨CD] NVARCHAR(4)
    , [予備7原価CD] NVARCHAR(4)
    , [予備7単価] DECIMAL(12, 0)
	, [予備8通貨CD] NVARCHAR(4)
    , [予備8原価CD] NVARCHAR(4)
    , [予備8単価] DECIMAL(12, 0)
	, [予備9通貨CD] NVARCHAR(4)
    , [予備9原価CD] NVARCHAR(4)
    , [予備9単価] DECIMAL(12, 0)
	, [予備10通貨CD] NVARCHAR(4)
    , [予備10原価CD] NVARCHAR(4)
    , [予備10単価] DECIMAL(12, 0)
	, [予備11通貨CD] NVARCHAR(4)
    , [予備11原価CD] NVARCHAR(4)
    , [予備11単価] DECIMAL(12, 0)
    , [成約先状況1] NVARCHAR(50)
    , [成約先状況2] NVARCHAR(50)
    , [成約先状況3] NVARCHAR(50)
    , [成約先状況4] NVARCHAR(50)
    , [成約先状況5] NVARCHAR(50)
    , FREETIME NVARCHAR(10)
    , [FREETIME備考] NVARCHAR(100)
    , [備考] NVARCHAR(100)
    , [Freight区分] NVARCHAR(2) --20240624ueda追加
    , [連携状態FLG] NVARCHAR(1)
    , [複写_契約期間開始日] DATETIME
    , [複写_契約期間終了日] DATETIME
    , [複写_発地CD] NVARCHAR(5)
    , [複写_着地CD] NVARCHAR(5)
    , [複写_原価項目単価] DECIMAL(12, 0)
    , [複写_LSS単価] DECIMAL(12, 0)
    , [複写_OBS単価] DECIMAL(12, 0)
    , [複写_DOCFEE単価] DECIMAL(12, 0)
    , [複写_DOCFEE_単価] DECIMAL(12, 0)
    , [複写_THC単価] DECIMAL(12, 0)
    , [複写_FAF単価] DECIMAL(12, 0)
    , [複写_YAS単価] DECIMAL(12, 0)
    , [複写_EBS単価] DECIMAL(12, 0)
    , [複写_CIC単価] DECIMAL(12, 0)
    , [複写_EMC単価] DECIMAL(12, 0)
    , [複写_PCS単価] DECIMAL(12, 0)
    , [複写_PSF単価] DECIMAL(12, 0)
    , [複写_PSS単価] DECIMAL(12, 0)
    , [複写_SEALFEE単価] DECIMAL(12, 0)
    , [複写_CML単価] DECIMAL(12, 0)
    , [複写_AMS単価] DECIMAL(12, 0)
    , [複写_EFF単価] DECIMAL(12, 0)
    , [複写_CAF単価] DECIMAL(12, 0)
    , [複写_CRC単価] DECIMAL(12, 0)
    , [複写_T_S単価] DECIMAL(12, 0)
    , [複写_ADDITIONAL単価] DECIMAL(12, 0)
    , [複写_HDS単価] DECIMAL(12, 0)
    , [複写_D_O交換費用_単価] DECIMAL(12, 0)      
    , [複写_EMC_単価] DECIMAL(12, 0)
    , [複写_FAF_YAS_EBS単価] DECIMAL(12, 0)
    , [複写_SPCG単価] DECIMAL(12, 0)
    , [複写_予備4単価] DECIMAL(12, 0)
    , [複写_予備5単価] DECIMAL(12, 0)
    , [複写_予備6単価] DECIMAL(12, 0)
    , [複写_予備7単価] DECIMAL(12, 0)
    , [複写_予備8単価] DECIMAL(12, 0)
    , [複写_予備9単価] DECIMAL(12, 0)
    , [複写_予備10単価] DECIMAL(12, 0)
    , [複写_予備11単価] DECIMAL(12, 0)
    , [複写_FREETIME] NVARCHAR(10)
    , [複写_請求先CD] NVARCHAR(9)
    , [複写_Freight区分] NVARCHAR(2) -- 一意エラー対応 2026.2.27
    );
    -- 一時テーブルに登録用JSONデータ展開(管理NOも採番)
    INSERT INTO  #TEMP_ADD_JSON
    SELECT
      NEWID() AS 管理NO
    , [処理区分]
    , [成約NO]
    , [行NO]
    , [請求先CD]
    -- 日付⇒Jsonはシリアル値で渡される為、シリアル値を変換が必要
    -- ExcelとSQLServerでは、シリアル値の基準値にズレがあるため、-2としている。
    , CONVERT(DATE, CONVERT(DATETIME, [契約期間開始日] - 2)) AS [契約期間開始日]        -- 契約期間開始日
    , CONVERT(DATE, CONVERT(DATETIME, [契約期間終了日] - 2)) AS [契約期間終了日]        -- 契約期間終了日
    , [原価項目通貨CD]
    , [原価項目単位CD]
    , [原価項目単価]
    , [発地CD]
    , [船社CD]
    , [ルートCD]
    , [着地CD]
    , [DOCFEE通貨CD]
    , [DOCFEE原価CD]
    , [DOCFEE単価]
    , [DOCFEE_通貨CD]
    , [DOCFEE_原価CD]
    , [DOCFEE_単価]
    , [THC通貨CD]
    , [THC原価CD]
    , [THC単価]
    , [LSS通貨CD]
    , [LSS原価CD]
    , [LSS単価]
    , [FAF通貨CD]
    , [FAF原価CD]
    , [FAF単価]
    , [YAS通貨CD]
    , [YAS原価CD]
    , [YAS単価]
    , [EBS通貨CD]
    , [EBS原価CD]
    , [EBS単価]
    , [CIC通貨CD]
    , [CIC原価CD]
    , [CIC単価]
    , [EMC通貨CD]
    , [EMC原価CD]
    , [EMC単価]
    , [PCS通貨CD]
    , [PCS原価CD]
    , [PCS単価]
    , [OBS通貨CD]
    , [OBS原価CD]
    , [OBS単価]
    , [PSF通貨CD]
    , [PSF原価CD]
    , [PSF単価]
    , [PSS通貨CD]
    , [PSS原価CD]
    , [PSS単価]
    , [SEALFEE通貨CD]
    , [SEALFEE原価CD]
    , [SEALFEE単価]
    , [CML通貨CD]
    , [CML原価CD]
    , [CML単価]
    , [AMS通貨CD]
    , [AMS原価CD]
    , [AMS単価]
    , [EFF通貨CD]
    , [EFF原価CD]
    , [EFF単価]
    , [CAF通貨CD]
    , [CAF原価CD]
    , [CAF単価]
    , [CRC通貨CD]
    , [CRC原価CD]
    , [CRC単価]
    , [T_S通貨CD]
    , [T_S原価CD]
    , [T_S単価]
    , [ADDITIONAL通貨CD]
    , [ADDITIONAL原価CD]
    , [ADDITIONAL単価]
    , [HDS通貨CD]
    , [HDS原価CD]
    , [HDS単価]
    , [D_O交換費用※通貨CD]
    , [D_O交換費用※原価CD]
    , [D_O交換費用※単価]
    , [EMC※通貨CD] 
    , [EMC※原価CD] 
    , [EMC※単価]
	, [FAF_YAS_EBS通貨CD] 
    , [FAF_YAS_EBS原価CD] 
    , [FAF_YAS_EBS単価]
	, [SPCG通貨CD] 
    , [SPCG原価CD] 
    , [SPCG単価]
	, [予備4通貨CD] 
    , [予備4原価CD] 
    , [予備4単価]
	, [予備5通貨CD] 
    , [予備5原価CD] 
    , [予備5単価]
	, [予備6通貨CD] 
    , [予備6原価CD] 
    , [予備6単価]
	, [予備7通貨CD] 
    , [予備7原価CD] 
    , [予備7単価]
	, [予備8通貨CD] 
    , [予備8原価CD] 
    , [予備8単価]
	, [予備9通貨CD] 
    , [予備9原価CD] 
    , [予備9単価]
	, [予備10通貨CD]
    , [予備10原価CD]
    , [予備10単価]
	, [予備11通貨CD]
    , [予備11原価CD]
    , [予備11単価]
    , [成約先状況1]
    , [成約先状況2]
    , [成約先状況3]
    , [成約先状況4]
    , [成約先状況5]
    , FREETIME
    , [FREETIME備考]
    , [備考]
    , [Freight区分] --20240624ueda追加
    , [連携状態FLG]
    -- 日付⇒Jsonはシリアル値で渡される為、シリアル値を変換が必要
    -- ExcelとSQLServerではシリアル値の基準値にズレがあるため、-2としている。
    , CONVERT(DATE, CONVERT(DATETIME, [複写_契約期間開始日] - 2)) AS [複写_契約期間開始日] -- 契約期間開始日
    , CONVERT(DATE, CONVERT(DATETIME, [複写_契約期間終了日] - 2)) AS [複写_契約期間終了日] -- 契約期間終了日
    , [複写_発地CD]
    , [複写_着地CD]
    , [複写_原価項目単価]
    , [複写_LSS単価]
    , [複写_OBS単価]
    , [複写_DOCFEE単価]
    , [複写_DOCFEE_単価]
    , [複写_THC単価]
    , [複写_FAF単価]
    , [複写_YAS単価]
    , [複写_EBS単価]
    , [複写_CIC単価]
    , [複写_EMC単価]
    , [複写_PCS単価]
    , [複写_PSF単価]
    , [複写_PSS単価]
    , [複写_SEALFEE単価]
    , [複写_CML単価]
    , [複写_AMS単価]
    , [複写_EFF単価]
    , [複写_CAF単価]
    , [複写_CRC単価]
    , [複写_T_S単価]
    , [複写_ADDITIONAL単価]
    , [複写_HDS単価]
    , [複写_D_O交換費用_単価]
    , [複写_EMC_単価]
    , [複写_FAF_YAS_EBS単価]
    , [複写_SPCG単価]
    , [複写_予備4単価]
    , [複写_予備5単価]
    , [複写_予備6単価]
    , [複写_予備7単価]
    , [複写_予備8単価]
    , [複写_予備9単価]
    , [複写_予備10単価]
    , [複写_予備11単価]
    , [複写_FREETIME]
    , [複写_請求先CD]
	, [複写_Freight区分]  -- 一意エラー対応 2026.2.27
    FROM
      OPENJSON(@adddata_jsonstring)
    WITH
    ( 
      [管理NO] NVARCHAR(36)                       '$."画面_管理NO"'
    , [処理区分] NVARCHAR(1)                      '$."処理区分"'
    , [成約NO] NVARCHAR(12)                       '$."成約NO"'
    , [行NO] NVARCHAR(2)                          '$."行NO"'
    , [請求先CD] NVARCHAR(9)                      '$."請求先CD"'
    , [契約期間開始日] INT                        '$."契約期間開始日"'
    , [契約期間終了日] INT                        '$."契約期間終了日"'
    , [原価項目通貨CD] NVARCHAR(4)                '$."原価項目通貨CD"'
    , [原価項目単位CD] NVARCHAR(4)                '$."原価項目単位CD"'
    , [原価項目単価] DECIMAL(12, 0)               '$."原価項目単価"'
    , [発地CD] NVARCHAR(5)                        '$."発地CD"'
    , [船社CD] NVARCHAR(3)                        '$."船社CD"'
    , [ルートCD] NVARCHAR(5)                      '$."ルートCD"'
    , [着地CD] NVARCHAR(5)                        '$."着地CD"'
    , [DOCFEE通貨CD] NVARCHAR(4)                  '$."DOCFEE通貨CD"'
    , [DOCFEE原価CD] NVARCHAR(4)                  '$."DOCFEE原価CD"'
    , [DOCFEE単価] DECIMAL(12, 0)                 '$."DOCFEE単価"'
    , [DOCFEE_通貨CD] NVARCHAR(4)                 '$."DOCFEE_通貨CD"'
    , [DOCFEE_原価CD] NVARCHAR(4)                 '$."DOCFEE_原価CD"'
    , [DOCFEE_単価] DECIMAL(12, 0)                '$."DOCFEE_単価"'
    , [THC通貨CD] NVARCHAR(4)                     '$."THC通貨CD"'
    , [THC原価CD] NVARCHAR(4)                     '$."THC原価CD"'
    , [THC単価] DECIMAL(12, 0)                    '$."THC単価"'
    , [LSS通貨CD] NVARCHAR(4)                     '$."LSS通貨CD"'
    , [LSS原価CD] NVARCHAR(4)                     '$."LSS原価CD"'
    , [LSS単価] DECIMAL(12, 0)                    '$."LSS単価"'
    , [FAF通貨CD] NVARCHAR(4)                     '$."FAF通貨CD"'
    , [FAF原価CD] NVARCHAR(4)                     '$."FAF原価CD"'
    , [FAF単価] DECIMAL(12, 0)                    '$."FAF単価"'
    , [YAS通貨CD] NVARCHAR(4)                     '$."YAS通貨CD"'
    , [YAS原価CD] NVARCHAR(4)                     '$."YAS原価CD"'
    , [YAS単価] DECIMAL(12, 0)                    '$."YAS単価"'
    , [EBS通貨CD] NVARCHAR(4)                     '$."EBS通貨CD"'
    , [EBS原価CD] NVARCHAR(4)                     '$."EBS原価CD"'
    , [EBS単価] DECIMAL(12, 0)                    '$."EBS単価"'
    , [CIC通貨CD] NVARCHAR(4)                     '$."CIC通貨CD"'
    , [CIC原価CD] NVARCHAR(4)                     '$."CIC原価CD"'
    , [CIC単価] DECIMAL(12, 0)                    '$."CIC単価"'
    , [EMC通貨CD] NVARCHAR(4)                     '$."EMC通貨CD"'
    , [EMC原価CD] NVARCHAR(4)                     '$."EMC原価CD"'
    , [EMC単価] DECIMAL(12, 0)                    '$."EMC単価"'
    , [PCS通貨CD] NVARCHAR(4)                     '$."PCS通貨CD"'
    , [PCS原価CD] NVARCHAR(4)                     '$."PCS原価CD"'
    , [PCS単価] DECIMAL(12, 0)                    '$."PCS単価"'
    , [OBS通貨CD] NVARCHAR(4)                     '$."OBS通貨CD"'
    , [OBS原価CD] NVARCHAR(4)                     '$."OBS原価CD"'
    , [OBS単価] DECIMAL(12, 0)                    '$."OBS単価"'
    , [PSF通貨CD] NVARCHAR(4)                     '$."PSF通貨CD"'
    , [PSF原価CD] NVARCHAR(4)                     '$."PSF原価CD"'
    , [PSF単価] DECIMAL(12, 0)                    '$."PSF単価"'
    , [PSS通貨CD] NVARCHAR(4)                     '$."PSS通貨CD"'
    , [PSS原価CD] NVARCHAR(4)                     '$."PSS原価CD"'
    , [PSS単価] DECIMAL(12, 0)                    '$."PSS単価"'
    , [SEALFEE通貨CD] NVARCHAR(4)                 '$."SEALFEE通貨CD"'
    , [SEALFEE原価CD] NVARCHAR(4)                 '$."SEALFEE原価CD"'
    , [SEALFEE単価] DECIMAL(12, 0)                '$."SEALFEE単価"'
    , [CML通貨CD] NVARCHAR(4)                     '$."CML通貨CD"'
    , [CML原価CD] NVARCHAR(4)                     '$."CML原価CD"'
    , [CML単価] DECIMAL(12, 0)                    '$."CML単価"'
    , [AMS通貨CD] NVARCHAR(4)                     '$."AMS通貨CD"'
    , [AMS原価CD] NVARCHAR(4)                     '$."AMS原価CD"'
    , [AMS単価] DECIMAL(12, 0)                    '$."AMS単価"'
    , [EFF通貨CD] NVARCHAR(4)                     '$."EFF通貨CD"'
    , [EFF原価CD] NVARCHAR(4)                     '$."EFF原価CD"'
    , [EFF単価] DECIMAL(12, 0)                    '$."EFF単価"'
    , [CAF通貨CD] NVARCHAR(4)                     '$."CAF通貨CD"'
    , [CAF原価CD] NVARCHAR(4)                     '$."CAF原価CD"'
    , [CAF単価] DECIMAL(12, 0)                    '$."CAF単価"'
    , [CRC通貨CD] NVARCHAR(4)                     '$."CRC通貨CD"'
    , [CRC原価CD] NVARCHAR(4)                     '$."CRC原価CD"'
    , [CRC単価] DECIMAL(12, 0)                    '$."CRC単価"'
    , [T_S通貨CD] NVARCHAR(4)                     '$."T_S通貨CD"'
    , [T_S原価CD] NVARCHAR(4)                     '$."T_S原価CD"'
    , [T_S単価] DECIMAL(12, 0)                    '$."T_S単価"'
    , [ADDITIONAL通貨CD] NVARCHAR(4)              '$."ADDITIONAL通貨CD"'
    , [ADDITIONAL原価CD] NVARCHAR(4)              '$."ADDITIONAL原価CD"'
    , [ADDITIONAL単価] DECIMAL(12, 0)             '$."ADDITIONAL単価"'
    , [HDS通貨CD] NVARCHAR(4)                     '$."HDS通貨CD"'
    , [HDS原価CD] NVARCHAR(4)                     '$."HDS原価CD"'
    , [HDS単価] DECIMAL(12, 0)                    '$."HDS単価"'
    , [D_O交換費用※通貨CD] NVARCHAR(4)           '$."D_O交換費用_通貨CD"'
    , [D_O交換費用※原価CD] NVARCHAR(4)           '$."D_O交換費用_原価CD"'
    , [D_O交換費用※単価] DECIMAL(12, 0)          '$."D_O交換費用_単価"'
	, [EMC※通貨CD] NVARCHAR(4)                   '$."EMC_通貨CD"'
    , [EMC※原価CD] NVARCHAR(4)                   '$."EMC_原価CD"'
    , [EMC※単価] DECIMAL(12, 0)				  '$."EMC_単価"'
	, [FAF_YAS_EBS通貨CD] NVARCHAR(4)			  '$."FAF_YAS_EBS通貨CD"'
    , [FAF_YAS_EBS原価CD] NVARCHAR(4)			  '$."FAF_YAS_EBS原価CD"'
    , [FAF_YAS_EBS単価] DECIMAL(12, 0)			  '$."FAF_YAS_EBS単価"'
	, [SPCG通貨CD] NVARCHAR(4)					  '$."SPCG通貨CD"'
    , [SPCG原価CD] NVARCHAR(4)					  '$."SPCG原価CD"'
    , [SPCG単価] DECIMAL(12, 0)				  '$."SPCG単価"'
	, [予備4通貨CD] NVARCHAR(4)					  '$."予備4通貨CD"'
    , [予備4原価CD] NVARCHAR(4)					  '$."予備4原価CD"'
    , [予備4単価] DECIMAL(12, 0)				  '$."予備4単価"'
	, [予備5通貨CD] NVARCHAR(4)					  '$."予備5通貨CD"'
    , [予備5原価CD] NVARCHAR(4)					  '$."予備5原価CD"'
    , [予備5単価] DECIMAL(12, 0)				  '$."予備5単価"'
	, [予備6通貨CD] NVARCHAR(4)					  '$."予備6通貨CD"'
    , [予備6原価CD] NVARCHAR(4)					  '$."予備6原価CD"'
    , [予備6単価] DECIMAL(12, 0)				  '$."予備6単価"'
	, [予備7通貨CD] NVARCHAR(4)					  '$."予備7通貨CD"'
    , [予備7原価CD] NVARCHAR(4)					  '$."予備7原価CD"'
    , [予備7単価] DECIMAL(12, 0)				  '$."予備7単価"'
	, [予備8通貨CD] NVARCHAR(4)					  '$."予備8通貨CD"'
    , [予備8原価CD] NVARCHAR(4)					  '$."予備8原価CD"'
    , [予備8単価] DECIMAL(12, 0)				  '$."予備8単価"'
	, [予備9通貨CD] NVARCHAR(4)					  '$."予備9通貨CD"'
    , [予備9原価CD] NVARCHAR(4)					  '$."予備9原価CD"'
    , [予備9単価] DECIMAL(12, 0)				  '$."予備9単価"'
	, [予備10通貨CD] NVARCHAR(4)				  '$."予備10通貨CD"'
    , [予備10原価CD] NVARCHAR(4)				  '$."予備10原価CD"'
    , [予備10単価] DECIMAL(12, 0)				  '$."予備10単価"'
	, [予備11通貨CD] NVARCHAR(4)				  '$."予備11通貨CD"'
    , [予備11原価CD] NVARCHAR(4)				  '$."予備11原価CD"'
    , [予備11単価] DECIMAL(12, 0)				  '$."予備11単価"'
    , [成約先状況1] NVARCHAR(50)                  '$."成約先状況1"'
    , [成約先状況2] NVARCHAR(50)                  '$."成約先状況2"'
    , [成約先状況3] NVARCHAR(50)                  '$."成約先状況3"'
    , [成約先状況4] NVARCHAR(50)                  '$."成約先状況4"'
    , [成約先状況5] NVARCHAR(50)                  '$."成約先状況5"'
    , FREETIME NVARCHAR(10)                       '$."FREETIME"'
    , [FREETIME備考] NVARCHAR(100)                '$."FREETIME備考"'
    , [備考] NVARCHAR(100)                        '$."備考"'
    , [Freight区分] NVARCHAR(2)                   '$."Freight区分"' --20240624ueda追加
    , [連携状態FLG] NVARCHAR(1)                   '$."連携状態FLG"'
    , [複写_契約期間開始日] INT                   '$."複写_契約期間開始日"'
    , [複写_契約期間終了日] INT                   '$."複写_契約期間終了日"'
    , [複写_発地CD] NVARCHAR(5)                   '$."複写_発地CD"'
    , [複写_着地CD] NVARCHAR(5)                   '$."複写_着地CD"'
    , [複写_原価項目単価] DECIMAL(12, 0)          '$."複写_原価項目単価"'
    , [複写_LSS単価] DECIMAL(12, 0)               '$."複写_LSS単価"'
    , [複写_OBS単価] DECIMAL(12, 0)               '$."複写_OBS単価"'
    , [複写_DOCFEE単価] DECIMAL(12, 0)            '$."複写_DOCFEE単価"'
    , [複写_DOCFEE_単価] DECIMAL(12, 0)           '$."複写_DOCFEE_単価"'
    , [複写_THC単価] DECIMAL(12, 0)               '$."複写_THC単価"'
    , [複写_FAF単価] DECIMAL(12, 0)               '$."複写_FAF単価"'
    , [複写_YAS単価] DECIMAL(12, 0)               '$."複写_YAS単価"'
    , [複写_EBS単価] DECIMAL(12, 0)               '$."複写_EBS単価"'
    , [複写_CIC単価] DECIMAL(12, 0)               '$."複写_CIC単価"'
    , [複写_EMC単価] DECIMAL(12, 0)               '$."複写_EMC単価"'
    , [複写_PCS単価] DECIMAL(12, 0)               '$."複写_PCS単価"'
    , [複写_PSF単価] DECIMAL(12, 0)               '$."複写_PSF単価"'
    , [複写_PSS単価] DECIMAL(12, 0)               '$."複写_PSS単価"'
    , [複写_SEALFEE単価] DECIMAL(12, 0)           '$."複写_SEALFEE単価"'
    , [複写_CML単価] DECIMAL(12, 0)               '$."複写_CML単価"'
    , [複写_AMS単価] DECIMAL(12, 0)               '$."複写_AMS単価"'
    , [複写_EFF単価] DECIMAL(12, 0)               '$."複写_EFF単価"'
    , [複写_CAF単価] DECIMAL(12, 0)               '$."複写_CAF単価"'
    , [複写_CRC単価] DECIMAL(12, 0)               '$."複写_CRC単価"'
    , [複写_T_S単価] DECIMAL(12, 0)               '$."複写_T_S単価"'
    , [複写_ADDITIONAL単価] DECIMAL(12, 0)        '$."複写_ADDITIONAL単価"'
    , [複写_HDS単価] DECIMAL(12, 0)               '$."複写_HDS単価"'
    , [複写_D_O交換費用_単価] DECIMAL(12, 0)      '$."複写_D_O交換費用_単価"'
    , [複写_EMC_単価] DECIMAL(12, 0)             '$."複写_EMC_単価"'
    , [複写_FAF_YAS_EBS単価] DECIMAL(12, 0)       '$."複写_FAF_YAS_EBS単価"'
    , [複写_SPCG単価] DECIMAL(12, 0)             '$."複写_SPCG単価"'
    , [複写_予備4単価] DECIMAL(12, 0)             '$."複写_予備4単価"'
    , [複写_予備5単価] DECIMAL(12, 0)             '$."複写_予備5単価"'
    , [複写_予備6単価] DECIMAL(12, 0)             '$."複写_予備6単価"'
    , [複写_予備7単価] DECIMAL(12, 0)             '$."複写_予備7単価"'
    , [複写_予備8単価] DECIMAL(12, 0)             '$."複写_予備8単価"'
    , [複写_予備9単価] DECIMAL(12, 0)             '$."複写_予備9単価"'
    , [複写_予備10単価] DECIMAL(12, 0)            '$."複写_予備10単価"'
    , [複写_予備11単価] DECIMAL(12, 0)            '$."複写_予備11単価"'
    , [複写_FREETIME] NVARCHAR(10)               '$."複写_FREETIME"'
    , [複写_請求先CD] NVARCHAR(9)                '$."複写_請求先CD"'
    , [複写_Freight区分] NVARCHAR(2)             '$."複写_Freight区分"'  -- 一意エラー対応 2026.2.27
    ) js;

    -- 変数
    DECLARE @管理NO nvarchar(36);

    -- *** 更新処理 ***
    -- 変数
    DECLARE @更新対象件数 int;
    SELECT
      @更新対象件数 = COUNT(*)
    FROM 
      #TEMP_UPD_JSON;

    IF @更新対象件数 > 0
    BEGIN
      -- 変数
      DECLARE @指示済み状態件数 nvarchar(1);
      DECLARE @仕入更新件数 int;

      -- 指示済み状態の場合は、エラーとする
      -- 仕入が変更されている場合は、排他エラーとして終了
      IF EXISTS(SELECT 1 FROM #TEMP_UPD_JSON WHERE 連携状態FLG = '2')
      BEGIN
        SET @out_return = 0;  -- 異常終了
        SET @out_message = '指示済み存在エラー';
        RETURN;
      END;

      -- T_仕入情報ユニークチェック
      SET @管理NO = NULL;
      SELECT TOP 1
        @管理NO = TS.[管理NO]
      , @out_keiyakuStartDate = TS.[契約期間開始日]
      , @out_keiyakuEndDate = TS.[契約期間終了日]
      , @out_hatuti = TS.[発地CD]
      , @out_tyakuti = TS.[着地CD]
      , @out_sensya = TS.[船社CD]
      , @out_rute = TS.[ルートCD]
      , @out_seikyusaki = TS.[請求先CD]
      , @out_kontenaType = TS.[原価項目単位CD]
      , @out_seiyaku5 = TS.[成約先状況5]
      , @out_sagyoukeitai = TS.[作業形態CD]
      , @out_freightkbn = TS.[Freight区分]   -- 一意エラー対応 2026.2.27
      FROM
        T_仕入情報 AS TS
      INNER JOIN
        #TEMP_UPD_JSON AS JS
       ON JS.契約期間開始日 = TS.契約期間開始日
      AND JS.契約期間終了日 = TS.契約期間終了日
      AND JS.発地CD = TS.発地CD
      AND JS.着地CD = TS.着地CD
      AND JS.船社CD = TS.船社CD
      AND JS.ルートCD = TS.ルートCD
      AND JS.請求先CD = TS.請求先CD
      AND JS.原価項目単位CD = TS.原価項目単位CD
      AND CONCAT(JS.成約先状況5,'') = CONCAT(TS.成約先状況5,'')
      AND JS.Freight区分 = TS.Freight区分   -- 一意エラー対応 2026.2.27
      AND JS.管理NO <> TS.管理NO
      WHERE
          TS.作業形態CD = 'EFCL';
      IF NOT @管理NO IS NULL
      BEGIN
        SET @out_return = 0;  -- 異常終了
        SET @out_message = '更新：ユニークキー重複';
        RETURN;
      END;

      -- T_仕入状態の更新
      UPDATE T_仕入情報
      SET
        [担当者] = @in_tanto                        -- 担当者
      , [処理区分] = CASE 
	                     WHEN UPD.[連携状態FLG] IS NULL OR UPD.[連携状態FLG] = '0' THEN '1'
						 WHEN UPD.[処理区分] = '3' THEN '3'
                         ELSE '2'
                     END                                   -- 処理区分
      , [成約NO] = UPD.[成約NO]                            -- 成約NO
      , [成約NO行] = UPD.[行NO]                            -- 成約NO行
      , [請求先CD] = UPD.[請求先CD]                        -- 請求先CD
      , [成約先状況1] = UPD.[成約先状況1]                  -- 成約先状況1
      , [成約先状況2] = UPD.[成約先状況2]                  -- 成約先状況2
      , [成約先状況3] = UPD.[成約先状況3]                  -- 成約先状況3
      , [成約先状況4] = UPD.[成約先状況4]                  -- 成約先状況4
      , [成約先状況5] = UPD.[成約先状況5]                  -- 成約先状況5
      , [成約先状況6] = UPD.[成約NO]                       -- 成約先状況6
      , [契約期間開始日] = UPD.[契約期間開始日]            -- 契約期間開始日
      , [契約期間終了日] = UPD.[契約期間終了日]            -- 契約期間終了日
      , [原価項目通貨CD] = UPD.[原価項目通貨CD]            -- 原価項目通貨CD
      , [原価項目単位CD] = UPD.[原価項目単位CD]            -- 原価項目単位CD
      , [原価項目単価] = UPD.[原価項目単価]                -- 原価項目単価
      , [備考] = UPD.[備考]                                -- 備考
      , [発地CD] = UPD.[発地CD]                            -- 発地CD
      , [船社CD] = UPD.[船社CD]                            -- 船社CD
      , [ルートCD] = UPD.[ルートCD]                        -- ルートCD
      , [着地CD] = UPD.[着地CD]                            -- 着地CD
      , [Freight区分] = UPD.[Freight区分]                  -- Freight区分
      , [DOCFEE通貨CD] = UPD.[DOCFEE通貨CD]                -- DOCFEE通貨CD
      , [DOCFEE原価CD] = UPD.[DOCFEE原価CD]                -- DOCFEE原価CD
      , [DOCFEE単価] = UPD.[DOCFEE単価]                    -- DOCFEE単価
      , [DOCFEE※通貨CD] = UPD.[DOCFEE_通貨CD]             -- DOCFEE通貨CD
      , [DOCFEE※原価CD] = UPD.[DOCFEE_原価CD]             -- DOCFEE原価CD
      , [DOCFEE※単価] = UPD.[DOCFEE_単価]                 -- DOCFEE単価
      , [THC通貨CD] = UPD.[THC通貨CD]                      -- THC通貨CD
      , [THC原価CD] = UPD.[THC原価CD]                      -- THC原価CD
      , [THC単価] = UPD.[THC単価]                          -- THC単価
      , [LSS通貨CD] = UPD.[LSS通貨CD]                      -- LSS通貨CD
      , [LSS原価CD] = UPD.[LSS原価CD]                      -- LSS原価CD
      , [LSS単価] = UPD.[LSS単価]                          -- LSS単価
      , [FAF通貨CD] = UPD.[FAF通貨CD]                      -- FAF通貨CD
      , [FAF原価CD] = UPD.[FAF原価CD]                      -- FAF原価CD
      , [FAF単価] = UPD.[FAF単価]                          -- FAF単価
      , [YAS通貨CD] = UPD.[YAS通貨CD]                      -- YAS通貨CD
      , [YAS原価CD] = UPD.[YAS原価CD]                      -- YAS原価CD
      , [YAS単価] = UPD.[YAS単価]                          -- YAS単価
      , [EBS通貨CD] = UPD.[EBS通貨CD]                      -- EBS通貨CD
      , [EBS原価CD] = UPD.[EBS原価CD]                      -- EBS原価CD
      , [EBS単価] = UPD.[EBS単価]                          -- EBS単価
      , [CIC通貨CD] = UPD.[CIC通貨CD]                      -- CIC通貨CD
      , [CIC原価CD] = UPD.[CIC原価CD]                      -- CIC原価CD
      , [CIC単価] = UPD.[CIC単価]                          -- CIC単価
      , [EMC通貨CD] = UPD.[EMC通貨CD]                      -- EMC通貨CD
      , [EMC原価CD] = UPD.[EMC原価CD]                      -- EMC原価CD
      , [EMC単価] = UPD.[EMC単価]                          -- EMC単価
      , [PCS通貨CD] = UPD.[PCS通貨CD]                      -- PCS通貨CD
      , [PCS原価CD] = UPD.[PCS原価CD]                      -- PCS原価CD
      , [PCS単価] = UPD.[PCS単価]                          -- PCS単価
      , [OBS通貨CD] = UPD.[OBS通貨CD]                      -- OBS通貨CD
      , [OBS原価CD] = UPD.[OBS原価CD]                      -- OBS原価CD
      , [OBS単価] = UPD.[OBS単価]                          -- OBS単価
      , [PSF通貨CD] = UPD.[PSF通貨CD]                      -- PSF通貨CD
      , [PSF原価CD] = UPD.[PSF原価CD]                      -- PSF原価CD
      , [PSF単価] = UPD.[PSF単価]                          -- PSF単価
      , [PSS通貨CD] = UPD.[PSS通貨CD]                      -- PSS通貨CD
      , [PSS原価CD] = UPD.[PSS原価CD]                      -- PSS原価CD
      , [PSS単価] = UPD.[PSS単価]                          -- PSS単価
      , [SEALFEE通貨CD] = UPD.[SEALFEE通貨CD]              -- SEALFEE通貨CD
      , [SEALFEE原価CD] = UPD.[SEALFEE原価CD]              -- SEALFEE原価CD
      , [SEALFEE単価] = UPD.[SEALFEE単価]                  -- SEALFEE単価
      , [CML通貨CD] = UPD.[CML通貨CD]                      -- CML通貨CD
      , [CML原価CD] = UPD.[CML原価CD]                      -- CML原価CD
      , [CML単価] = UPD.[CML単価]                          -- CML単価
      , [AMS通貨CD] = UPD.[AMS通貨CD]                      -- AMS通貨CD
      , [AMS原価CD] = UPD.[AMS原価CD]                      -- AMS原価CD
      , [AMS単価] = UPD.[AMS単価]                          -- AMS単価
      , [EFF通貨CD] = UPD.[EFF通貨CD]                      -- EFF通貨CD
      , [EFF原価CD] = UPD.[EFF原価CD]                      -- EFF原価CD
      , [EFF単価] = UPD.[EFF単価]                          -- EFF単価
      , [CAF通貨CD] = UPD.[CAF通貨CD]                      -- CAF通貨CD
      , [CAF原価CD] = UPD.[CAF原価CD]                      -- CAF原価CD
      , [CAF単価] = UPD.[CAF単価]                          -- CAF単価
      , [CRC通貨CD] = UPD.[CRC通貨CD]                      -- ORC通貨CD
      , [CRC原価CD] = UPD.[CRC原価CD]                      -- ORC原価CD
      , [CRC単価] = UPD.[CRC単価]                          -- ORC単価
      , [T_S通貨CD] = UPD.[T_S通貨CD]                      -- T_S通貨CD
      , [T_S原価CD] = UPD.[T_S原価CD]                      -- T_S原価CD
      , [T_S単価] = UPD.[T_S単価]                          -- T_S単価
      , [ADDITIONAL通貨CD] = UPD.[ADDITIONAL通貨CD]        -- ADDITIONAL通貨CD
      , [ADDITIONAL原価CD] = UPD.[ADDITIONAL原価CD]        -- ADDITIONAL原価CD
      , [ADDITIONAL単価] = UPD.[ADDITIONAL単価]            -- ADDITIONAL単価
      , [HDS通貨CD] = UPD.[HDS通貨CD]                      -- HDS通貨CD
      , [HDS原価CD] = UPD.[HDS原価CD]                      -- HDS原価CD
      , [HDS単価] = UPD.[HDS単価]                          -- HDS単価
      , [D_O交換費用※通貨CD] = UPD.[D_O交換費用※通貨CD]  -- D_O交換費用※通貨CD
      , [D_O交換費用※原価CD] = UPD.[D_O交換費用※原価CD]  -- D_O交換費用※原価CD
      , [D_O交換費用※単価] = UPD.[D_O交換費用※単価]      -- D_O交換費用※単価
	  , [EMC※通貨CD] = UPD.[EMC※通貨CD] 
      , [EMC※原価CD] = UPD.[EMC※原価CD] 
      , [EMC※単価]	= UPD.[EMC※単価]	  
	  , [FAF_YAS_EBS通貨CD] = UPD.[FAF_YAS_EBS通貨CD] 
      , [FAF_YAS_EBS原価CD] = UPD.[FAF_YAS_EBS原価CD] 
      , [FAF_YAS_EBS単価]	= UPD.[FAF_YAS_EBS単価]	  
	  , [SPCG通貨CD] = UPD.[SPCG通貨CD] 
      , [SPCG原価CD] = UPD.[SPCG原価CD] 
      , [SPCG単価]	= UPD.[SPCG単価]	  
	  , [予備4通貨CD] = UPD.[予備4通貨CD] 
      , [予備4原価CD] = UPD.[予備4原価CD] 
      , [予備4単価]	= UPD.[予備4単価]	  
	  , [予備5通貨CD] = UPD.[予備5通貨CD] 
      , [予備5原価CD] = UPD.[予備5原価CD] 
      , [予備5単価]	= UPD.[予備5単価]	  
	  , [予備6通貨CD] = UPD.[予備6通貨CD] 
      , [予備6原価CD] = UPD.[予備6原価CD] 
      , [予備6単価]	= UPD.[予備6単価]	  
	  , [予備7通貨CD] = UPD.[予備7通貨CD] 
      , [予備7原価CD] = UPD.[予備7原価CD] 
      , [予備7単価]	= UPD.[予備7単価]	  
	  , [予備8通貨CD] = UPD.[予備8通貨CD] 
      , [予備8原価CD] = UPD.[予備8原価CD] 
      , [予備8単価]	= UPD.[予備8単価]	  
	  , [予備9通貨CD] = UPD.[予備9通貨CD] 
      , [予備9原価CD] = UPD.[予備9原価CD] 
      , [予備9単価]	= UPD.[予備9単価]	  
	  , [予備10通貨CD] = UPD.[予備10通貨CD]
      , [予備10原価CD] = UPD.[予備10原価CD]
      , [予備10単価] = UPD.[予備10単価]  
	  , [予備11通貨CD] = UPD.[予備11通貨CD]
      , [予備11原価CD] = UPD.[予備11原価CD]
      , [予備11単価] = UPD.[予備11単価]  
      , FREETIME = UPD.FREETIME                            -- FreeTime
      , [FREETIME備考] = UPD.[FREETIME備考]                -- FreeTime備考
      , [連携状態FLG] = CASE WHEN UPD.[連携状態FLG] = '3'
                             THEN '1'
                             ELSE UPD.[連携状態FLG]
                        END                               -- 連携状態FLG
      , [FGC_LastModifier] = @in_tanto
      , [FGC_LastModifyDate] = GETDATE()
      FROM
        #TEMP_UPD_JSON AS UPD
      WHERE
          T_仕入情報.[管理NO] = UPD.[管理NO]
      AND T_仕入情報.[FGC_LastModifyDate] <= @in_haitaDate;

      SET @仕入更新件数 = @@ROWCOUNT;
      -- 仕入が変更されている場合は、排他エラーとして終了
      IF @仕入更新件数 <> @更新対象件数
      BEGIN
        SET @out_return = 0;  -- 異常終了
        SET @out_message = '排他エラー' + '(更新対象件数:' + CONVERT(NVARCHAR, @更新対象件数) + ', 仕入更新件数:' + CONVERT(NVARCHAR, @仕入更新件数) + ')';
        RETURN;
      END;

    END;

    -- ** 登録処理
    -- 変数
    DECLARE @登録対象件数 int;
    SELECT
      @登録対象件数 = COUNT(*)
    FROM 
      #TEMP_ADD_JSON;

    IF @登録対象件数 > 0
    BEGIN
      -- T_仕入情報ユニークチェック
      SET @管理NO = NULL;
      SELECT TOP 1
        @管理NO = TS.[管理NO]
      , @out_keiyakuStartDate = TS.[契約期間開始日]
      , @out_keiyakuEndDate = TS.[契約期間終了日]
      , @out_hatuti = TS.[発地CD]
      , @out_tyakuti = TS.[着地CD]
      , @out_sensya = TS.[船社CD]
      , @out_rute = TS.[ルートCD]
      , @out_seikyusaki = TS.[請求先CD]
      , @out_kontenaType = TS.[原価項目単位CD]
      , @out_seiyaku5 = TS.[成約先状況5]
      , @out_sagyoukeitai = TS.[作業形態CD]
      , @out_freightkbn = TS.[Freight区分]  -- 一意エラー対応 2026.2.27
      FROM
        T_仕入情報 AS TS
      INNER JOIN
        #TEMP_ADD_JSON AS JS
       ON JS.契約期間開始日 = TS.契約期間開始日
      AND JS.契約期間終了日 = TS.契約期間終了日
      AND JS.発地CD = TS.発地CD
      AND JS.着地CD = TS.着地CD
      AND JS.船社CD = TS.船社CD
      AND JS.ルートCD = TS.ルートCD
      AND JS.請求先CD = TS.請求先CD
      AND JS.原価項目単位CD = TS.原価項目単位CD
      AND CONCAT(JS.成約先状況5,'') = CONCAT(TS.成約先状況5,'')
      AND JS.Freight区分 = TS.Freight区分  -- 一意エラー対応 2026.2.27
      WHERE
          TS.作業形態CD = 'EFCL';
      IF NOT @管理NO IS NULL
      BEGIN
        SET @out_return = 0;  -- 異常終了
        SET @out_message = '登録：ユニークキー重複';
        RETURN;
      END;

      -- T_仕入情報
      INSERT INTO T_仕入情報
      SELECT
        管理NO                    -- 管理NO 
      , @in_tanto AS 担当者       -- 担当者
      , '1' AS 処理区分           -- 処理区分
      , 成約NO                    -- 成約NO
      , '0000' AS 成約NO枝番      -- 成約NO枝番
      , 行NO                      -- 成約NO行
      , '0' AS 貨物区分           -- 貨物区分
      , '0' AS 契約顧客区分       -- 契約顧客区分
      , 請求先CD                  -- 請求先CD
      , 成約先状況1               -- 成約先状況1
      , 成約先状況2               -- 成約先状況2
      , 成約先状況3               -- 成約先状況3
      , 成約先状況4               -- 成約先状況4
      , 成約先状況5               -- 成約先状況5
      , 成約NO AS 成約先状況6     -- 成約先状況6
      , 'EFCL' AS 作業形態CD      -- 作業形態CD
      , 契約期間開始日            -- 契約期間開始日
      , 契約期間終了日            -- 契約期間終了日
      , '2000' AS 原価項目C                                        -- 原価項目CD
      , 原価項目通貨CD                                             -- 原価項目通貨CD
      , 原価項目単位CD                                             -- 原価項目単位CD
      , 原価項目単価                                               -- 原価項目単価
      , 備考                                                       -- 備考
      , 発地CD                                                     -- 発地CD
      , 船社CD                                                     -- 船社CD
      , ルートCD                                                   -- ルートCD
      , 着地CD                                                     -- 着地CD
      , Freight区分                                                -- Freight区分
      , '2030' AS DOCFEECD                                         -- DOCFEECD
      , DOCFEE通貨CD                                               -- DOCFEE通貨CD
      , DOCFEE原価CD                                               -- DOCFEE原価CD
      , DOCFEE単価                                                 -- DOCFEE単価
      , '2031' AS [DOCFEE※CD]                                     -- DOCFEE2CD
      , DOCFEE_通貨CD AS [DOCFEE※通貨CD]                          -- DOCFEE※通貨CD
      , DOCFEE_原価CD AS [DOCFEE※原価CD]                          -- DOCFEE※原価CD
      , DOCFEE_単価 AS [DOCFEE※単価]                              -- DOCFEE※単価
      , '2010' AS THCCD                                            -- THCCD
      , THC通貨CD                                                  -- THC通貨CD
      , THC原価CD                                                  -- THC原価CD
      , THC単価                                                    -- THC単価
      , '2220'                                      AS LSSCD                 -- LSSCD         
      , LSS通貨CD                                                                -- LSS通貨CD
      , LSS原価CD                                                                -- LSS原価CD
      , LSS単価                                                                  -- LSS単価
      , '2050'                                      AS FAFCD                 -- FAFCD
      , FAF通貨CD                                                                -- FAF通貨CD
      , FAF原価CD                                                                -- FAF原価CD
      , FAF単価                                                                  -- FAF単価
      , '2060'                                      AS YASCD                 -- YASCD
      , YAS通貨CD                                                                -- YAS通貨CD
      , YAS原価CD                                                                -- YAS原価CD
      , YAS単価                                                                  -- YAS単価
      , '2070'                                      AS EBSCD                 -- EBSCD
      , EBS通貨CD                                                                -- EBS通貨CD
      , EBS原価CD                                                                -- EBS原価CD
      , EBS単価                                                                  -- EBS単価
      , '2160'                                      AS CICCD                 -- CICCD
      , CIC通貨CD                                                                -- CIC通貨CD
      , CIC原価CD                                                                -- CIC原価CD
      , CIC単価                                                                  -- CIC単価
      , '2210'                                      AS EMCCD                 -- EMCCD
      , EMC通貨CD                                                                -- EMC通貨CD
      , EMC原価CD                                                                -- EMC原価CD
      , EMC単価                                                                  -- EMC単価
      , '2240'                                      AS PCSCD                 -- PCSCD
      , PCS通貨CD                                                                -- PCS通貨CD
      , PCS原価CD                                                                -- PCS原価CD
      , PCS単価                                                                  -- PCS単価
      , '3190'                                      AS OBSCD                 -- OBSCD
      , OBS通貨CD                                                                -- OBS通貨CD
      , OBS原価CD                                                                -- OBS原価CD
      , OBS単価                                                                  -- OBS単価
      , '2637'                                      AS PSFCD                 -- PSFCD
      , PSF通貨CD                                                                -- PSF通貨CD
      , PSF原価CD                                                                -- PSF原価CD
      , PSF単価                                                                  -- PSF単価
      , '2250'                                      AS PSSCD                 -- PSSCD
      , PSS通貨CD                                                                -- PSS通貨CD
      , PSS原価CD                                                                -- PSS原価CD
      , PSS単価                                                                  -- PSS単価
      , '2780'                                      AS SEALFEECD             -- SEALFEECD
      , SEALFEE通貨CD                                                            -- SEALFEE通貨CD
      , SEALFEE原価CD                                                            -- SEALFEE原価CD
      , SEALFEE単価                                                              -- SEALFEE単価
      , '2750'                                      AS CMLCD                 -- CMLCD
      , CML通貨CD                                                                -- CML通貨CD
      , CML原価CD                                                                -- CML原価CD
      , CML単価                                                                  -- CML単価
      , '2636'                                      AS AMSCD                 -- AMSCD
      , AMS通貨CD                                                                -- AMS通貨CD
      , AMS原価CD                                                                -- AMS原価CD
      , AMS単価                                                                  -- AMS単価
      , '3590'                                      AS EFFCD                 -- EFFCD 
      , EFF通貨CD                                                                -- EFF通貨CD
      , EFF原価CD                                                                -- EFF原価CD
      , EFF単価                                                                  -- EFF単価
      , '2100'                                      AS CAFCD                 -- CAFCD 
      , CAF通貨CD                                                                -- CAF通貨CD
      , CAF原価CD                                                                -- CAF原価CD
      , CAF単価                                                                  -- CAF単価
      , '2190'                                      AS CRCCD                 -- CRCCD 
      , CRC通貨CD                                                                -- CRC通貨CD
      , CRC原価CD                                                                -- CRC原価CD
      , CRC単価                                                                  -- CRC単価
      , '2830'                                      AS T_SCD                 -- T_SCD 
      , T_S通貨CD                                                                -- T_S通貨CD
      , T_S原価CD                                                                -- T_S原価CD
      , T_S単価                                                                  -- T_S単価
      , '3090'                                      AS ADDITIONALCD          -- ADDITIONALCD 
      , ADDITIONAL通貨CD                                                         -- ADDITIONAL通貨CD
      , ADDITIONAL原価CD                                                         -- ADDITIONAL原価CD
      , ADDITIONAL単価                                                           -- ADDITIONAL単価
      , '2120'                                      AS HDSCD                 -- HDSCD 
      , HDS通貨CD                                                                -- HDS通貨CD
      , HDS原価CD                                                                -- HDS原価CD
      , HDS単価                                                                  -- HDS単価
      , '4100'                                      AS [D_O交換費用※CD]     -- D_O交換費用2CD 
      , [D_O交換費用※通貨CD]                                                    -- D_O交換費用※通貨CD
      , [D_O交換費用※原価CD]                                                    -- D_O交換費用※原価CD
      , [D_O交換費用※単価]                                                      -- D_O交換費用※単価
      , '2041'                                      AS [D_OFEE※CD]          -- D_OFEE※CD
      , NULL                                            AS [D_OFEE※通貨CD]      -- D_OFEE※通貨CD
      , NULL                                            AS [D_OFEE※原価CD]      -- D_OFEE※原価CD
      , NULL                                            AS [D_OFEE※単価]        -- D_OFEE※単価
      , '2020'                                      AS CFSCHGCD              -- CFSCHGCD  
      , NULL                                            AS CFSCHG通貨CD          -- CFSCHG通貨CD
      , NULL                                            AS CFSCHG原価CD          -- CFSCHG原価CD
      , NULL                                            AS CFSCHG単価            -- CFSCHG単価
      , '2490'                                      AS DRSCD                 -- DRSCD
      , NULL                                            AS DRS通貨CD             -- DRS通貨CD
      , NULL                                            AS DRS原価CD             -- DRS原価CD
      , NULL                                            AS DRS単価               -- DRS単価
      , '2130'                                      AS HDCCD                 -- HDCCD
      , NULL                                            AS HDC通貨CD             -- HDC通貨CD
      , NULL                                            AS HDC原価CD             -- HDC原価CD
      , NULL                                            AS HDC単価               -- HDC単価
      , '2111'                                      AS 搬出料CD              -- 搬出料CD
      , NULL                                            AS 搬出料通貨CD          -- 搬出料通貨CD
      , NULL                                            AS 搬出料原価CD          -- 搬出料原価CD
      , NULL                                            AS 搬出料単価            -- 搬出料単価
      , '2211'                                      AS [EMC※CD]               -- EMC※CD
      , [EMC※通貨CD]                                   AS [EMC※通貨CD]           -- EMC※通貨CD
      , [EMC※原価CD]                                   AS [EMC※原価CD]           -- EMC※原価CD
      , [EMC※単価]                                     AS [EMC※単価]             -- EMC※単価
      , '2080'                                      AS FAF_YAS_EBSCD               -- FAF_YAS_EBSCD
      , [FAF_YAS_EBS通貨CD]                             AS FAF_YAS_EBS通貨CD       -- FAF_YAS_EBS通貨CD
      , [FAF_YAS_EBS原価CD]                             AS FAF_YAS_EBS原価CD       -- FAF_YAS_EBS原価CD
      , [FAF_YAS_EBS単価]                               AS FAF_YAS_EBS単価         -- FAF_YAS_EBS単価
      , '2930'                                              AS SPCGCD               -- SPCGCD
      , [SPCG通貨CD]                                   AS SPCG通貨CD           -- SPCG通貨CD
      , [SPCG原価CD]                                   AS SPCG原価CD           -- SPCG原価CD
      , [SPCG単価]                                     AS SPCG単価             -- SPCG単価
      , ''                                              AS 予備4CD               -- 予備4CD
      , [予備4通貨CD]                                   AS 予備4通貨CD           -- 予備4通貨CD
      , [予備4原価CD]                                   AS 予備4原価CD           -- 予備4原価CD
      , [予備4単価]                                     AS 予備4単価             -- 予備4単価
      , ''                                              AS 予備5CD               -- 予備5CD
      , [予備5通貨CD]                                   AS 予備5通貨CD           -- 予備5通貨CD
      , [予備5原価CD]                                   AS 予備5原価CD           -- 予備5原価CD
      , [予備5単価]                                     AS 予備5単価             -- 予備5単価
      , ''                                              AS 予備6CD               -- 予備6CD
      , [予備6通貨CD]                                   AS 予備6通貨CD           -- 予備6通貨CD
      , [予備6原価CD]                                   AS 予備6原価CD           -- 予備6原価CD
      , [予備6単価]                                     AS 予備6単価             -- 予備6単価
      , ''                                              AS 予備7CD               -- 予備7CD
      , [予備7通貨CD]                                   AS 予備7通貨CD           -- 予備7通貨CD
      , [予備7原価CD]                                   AS 予備7原価CD           -- 予備7原価CD
      , [予備7単価]                                     AS 予備7単価             -- 予備7単価
      , ''                                              AS 予備8CD               -- 予備8CD
      , [予備8通貨CD]                                   AS 予備8通貨CD           -- 予備8通貨CD
      , [予備8原価CD]                                   AS 予備8原価CD           -- 予備8原価CD
      , [予備8単価]                                     AS 予備8単価             -- 予備8単価
      , ''                                              AS 予備9CD               -- 予備9CD
      , [予備9通貨CD]                                   AS 予備9通貨CD           -- 予備9通貨CD
      , [予備9原価CD]                                   AS 予備9原価CD           -- 予備9原価CD
      , [予備9単価]                                     AS 予備9単価             -- 予備9単価
      , ''                                              AS 予備10CD              -- 予備10CD
      , [予備10通貨CD]                                  AS 予備10通貨CD          -- 予備10通貨CD
      , [予備10原価CD]                                  AS 予備10原価CD          -- 予備10原価CD
      , [予備10単価]                                    AS 予備10単価            -- 予備10単価
      , ''                                              AS 予備11CD              -- 予備11CD
      , [予備11通貨CD]                                  AS 予備11通貨CD          -- 予備11通貨CD
      , [予備11原価CD]                                  AS 予備11原価CD          -- 予備11原価CD
      , [予備11単価]                                    AS 予備11単価            -- 予備11単価
      , FREETIME                                                                 -- FreeTime
      , FREETIME備考                                                             -- FreeTime備考
      , '0' AS 連携状態FLG                                                       -- 連携状態FLG
      , GETDATE()                                                                -- FGC_CreateDate
      , @in_tanto                                                                -- FGC_LastModifier
      , GETDATE()                                                                -- FGC_LastModifyDate
      , @in_tanto                                                                -- FGC_Creator
      , NULL                                                                     -- FGC_UpdateHelp
      , NULL                                                                     -- FGC_Rowversion
      , NULL                                                                     -- BAY連携最終更新日時 
      FROM
         #TEMP_ADD_JSON;

      -- T_仕入SB連携情報
      INSERT INTO T_仕入SB連携情報
      (
        管理NO
      , 契約期間開始日
      , 契約期間終了日
      , 作業形態CD
      , 原価項目単価
      , 発地CD
      , 着地CD
	  , Freight区分  -- 一意エラー対応 2026.2.27
      , DOCFEE単価
      , [DOCFEE※単価]
      , THC単価
      , LSS単価
      , FAF単価
      , YAS単価
      , EBS単価
      , CIC単価
      , EMC単価
      , PCS単価
      , OBS単価
      , PSF単価
      , PSS単価
      , SEALFEE単価
      , CML単価
      , AMS単価
      , EFF単価
      , CAF単価
      , CRC単価
      , T_S単価
      , ADDITIONAL単価
      , HDS単価
      , [D_O交換費用※単価]
      , [EMC※単価]
      , FAF_YAS_EBS単価
      , SPCG単価
      , 予備4単価
      , 予備5単価
      , 予備6単価
      , 予備7単価
      , 予備8単価
      , 予備9単価
      , 予備10単価
      , 予備11単価
      , FREETIME
      , 請求先CD
      , FGC_CreateDate
      , FGC_LastModifier
      , FGC_LastModifyDate
      , FGC_Creator
      )
      SELECT
        JS.管理NO                     -- 管理NO
      , JS.複写_契約期間開始日        -- 契約期間開始日
      , JS.複写_契約期間終了日        -- 契約期間終了日
      , 'EFCL'                        -- 作業形態CD
      , JS.複写_原価項目単価          -- 原価項目単価
      , JS.複写_発地CD                -- 発地CD
      , JS.複写_着地CD                -- 着地CD
      , JS.複写_Freight区分			  -- Freight区分 一意エラー対応 2026.2.27
      , JS.複写_DOCFEE単価            -- DOCFEE単価
      , JS.複写_DOCFEE_単価           -- DOCFEE※単価
      , JS.複写_THC単価               -- THC単価
      , JS.複写_LSS単価               -- LSS単価
      , JS.複写_FAF単価               -- FAF単価
      , JS.複写_YAS単価               -- YAS単価
      , JS.複写_EBS単価               -- EBS単価
      , JS.複写_CIC単価               -- CIC単価
      , JS.複写_EMC単価               -- EMC単価
      , JS.複写_PCS単価               -- PCS単価
      , JS.複写_OBS単価               -- OBS単価
      , JS.複写_PSF単価               -- PSF単価
      , JS.複写_PSS単価               -- PSS単価
      , JS.複写_SEALFEE単価           -- SEALFEE単価
      , JS.複写_CML単価               -- CML単価
      , JS.複写_AMS単価               -- AMS単価
      , JS.複写_EFF単価               -- EFF単価
      , JS.複写_CAF単価               -- CAF単価
      , JS.複写_CRC単価               -- CRC単価
      , JS.複写_T_S単価               -- T_S単価
      , JS.複写_ADDITIONAL単価        -- ADDITIONAL単価
      , JS.複写_HDS単価               -- HDS単価
      , JS.複写_D_O交換費用_単価      -- D_O交換費用※単価
      , JS.複写_EMC_単価              -- EMC※単価
      , JS.複写_FAF_YAS_EBS単価       -- FAF_YAS_EBS単価
      , JS.複写_SPCG単価             -- SPCG単価
      , JS.複写_予備4単価             -- 予備4単価
      , JS.複写_予備5単価             -- 予備5単価
      , JS.複写_予備6単価             -- 予備6単価
      , JS.複写_予備7単価             -- 予備7単価
      , JS.複写_予備8単価             -- 予備8単価
      , JS.複写_予備9単価             -- 予備9単価
      , JS.複写_予備10単価            -- 予備10単価
      , JS.複写_予備11単価            -- 予備11単価
      , JS.複写_FREETIME              -- FREETIME
      , JS.複写_請求先CD              -- 請求先CD
      , GETDATE()                     -- FGC_CreateDate
      , @in_tanto                     -- FGC_LastModifier
      , GETDATE()                     -- FGC_LastModifyDate
      , @in_tanto                     -- FGC_Creator
      FROM 
         #TEMP_ADD_JSON JS;
    END;

    SET @out_return = 1;  -- 正常終了
  END TRY  
  BEGIN CATCH 
    SET @out_return = 0;  -- 異常終了
    SET @out_message = ERROR_MESSAGE();
  END CATCH;
END;


GO

