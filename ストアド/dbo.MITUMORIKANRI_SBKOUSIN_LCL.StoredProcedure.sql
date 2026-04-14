USE [testfg]
GO

/****** Object:  StoredProcedure [dbo].[MITUMORIKANRI_SBKOUSIN_LCL]    Script Date: 2024/01/25 9:33:39 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO



ALTER PROCEDURE [dbo].[MITUMORIKANRI_SBKOUSIN_LCL]
  @in_seiyaku_no NVARCHAR(MAX)
, @in_tanto NVARCHAR(30)
, @in_haitaDate datetime
, @out_return BIT OUTPUT
, @out_message NVARCHAR(MAX) OUTPUT
AS
BEGIN
  BEGIN TRY
    -- *** SB連携時のデータを保持 ***
	--T_見積明細SB連携情報 のマージ処理
    MERGE T_見積明細SB連携情報LCL  SB_MM
      USING 
      (
        SELECT
            見積No, 管理No, 担当者CD, 処理区分
          , 成約NO, 成約NO枝番, 成約NO行, 貨物区分, 契約顧客区分, 請求先CD
          , 成約先状況1, 成約先状況2, 成約先状況3, 成約先状況4, 成約先状況5, 成約先状況6
          , 作業形態CD, 荷主CD, 契約期間開始日, 契約期間終了日
          , 発地CD, 船社CD, ルートCD, 着地CD
          , 請求項目CD, 請求項目通貨CD, 請求項目単位CD, 請求項目単価
          , 備考, 運送形態CD, 発地2CD, 発地2住所, 着地2CD, 着地2住所
          , ChargeCD1, Charge通貨単位CD1, Charge単位CD1, Charge単価1
          , ChargeCD2, Charge通貨単位CD2, Charge単位CD2, Charge単価2
          , ChargeCD3, Charge通貨単位CD3, Charge単位CD3, Charge単価3
          , ChargeCD4, Charge通貨単位CD4, Charge単位CD4, Charge単価4
          , ChargeCD5, Charge通貨単位CD5, Charge単位CD5, Charge単価5
          , ChargeCD6, Charge通貨単位CD6, Charge単位CD6, Charge単価6
          , ChargeCD7, Charge通貨単位CD7, Charge単位CD7, Charge単価7
          , ChargeCD8, Charge通貨単位CD8, Charge単位CD8, Charge単価8
          , ChargeCD9, Charge通貨単位CD9, Charge単位CD9, Charge単価9
          , ChargeCD10, Charge通貨単位CD10, Charge単位CD10, Charge単価10
          , ChargeCD11, Charge通貨単位CD11, Charge単位CD11, Charge単価11
          , ChargeCD12, Charge通貨単位CD12, Charge単位CD12, Charge単価12
          , ChargeCD13, Charge通貨単位CD13, Charge単位CD13, Charge単価13
          , ChargeCD14, Charge通貨単位CD14, Charge単位CD14, Charge単価14
          , ChargeCD15, Charge通貨単位CD15, Charge単位CD15, Charge単価15
          , ChargeCD16, Charge通貨単位CD16, Charge単位CD16, Charge単価16
          , ChargeCD17, Charge通貨単位CD17, Charge単位CD17, Charge単価17
          , ChargeCD18, Charge通貨単位CD18, Charge単位CD18, Charge単価18
          , ChargeCD19, Charge通貨単位CD19, Charge単位CD19, Charge単価19
          , ChargeCD20, Charge通貨単位CD20, Charge単位CD20, Charge単価20
          , TTS通貨CD, TTS単価, BaseFreight通貨CD, BaseFreight単価
          , GRI通貨CD, GRI単価, FreeTime, FreeTime備考
          , 合計概算, 粗利, 粗利率, サーチャージ改定日
          , D_O_CHARGECD, D_O_CHARGE通貨単位CD, D_O_CHARGE単位CD, D_O_CHARGE単価
        FROM
           T_見積明細情報LCL
        WHERE
           成約NO IN (SELECT value FROM STRING_SPLIT(@in_seiyaku_no, ','))
      ) MM
      ON   SB_MM.見積NO = MM.見積NO
      AND  SB_MM.管理NO = MM.管理NO
    WHEN MATCHED THEN
      UPDATE SET
          SB_MM.見積No = MM.見積No
        , SB_MM.管理No = MM.管理No
        , SB_MM.担当者CD = @in_tanto
        , SB_MM.処理区分 = MM.処理区分
        , SB_MM.成約NO = MM.成約NO
        , SB_MM.成約NO枝番 = MM.成約NO枝番
        , SB_MM.成約NO行 = MM.成約NO行
        , SB_MM.貨物区分 = MM.貨物区分
        , SB_MM.契約顧客区分 = MM.契約顧客区分
        , SB_MM.請求先CD = MM.請求先CD
        , SB_MM.成約先状況1 = MM.成約先状況1
        , SB_MM.成約先状況2 = MM.成約先状況2
        , SB_MM.成約先状況3 = MM.成約先状況3
        , SB_MM.成約先状況4 = MM.成約先状況4
        , SB_MM.成約先状況5 = MM.成約先状況5
        , SB_MM.成約先状況6 = MM.成約先状況6
        , SB_MM.作業形態CD = MM.作業形態CD
        , SB_MM.荷主CD = MM.荷主CD
        , SB_MM.契約期間開始日 = MM.契約期間開始日
        , SB_MM.契約期間終了日 = MM.契約期間終了日
        , SB_MM.発地CD = MM.発地CD
        , SB_MM.船社CD = MM.船社CD
        , SB_MM.ルートCD = MM.ルートCD
        , SB_MM.着地CD = MM.着地CD
        , SB_MM.請求項目CD = MM.請求項目CD
        , SB_MM.請求項目通貨CD = MM.請求項目通貨CD
        , SB_MM.請求項目単位CD = MM.請求項目単位CD
        , SB_MM.請求項目単価 = MM.請求項目単価
        , SB_MM.備考 = MM.備考
        , SB_MM.運送形態CD = MM.運送形態CD
        , SB_MM.発地2CD = MM.発地2CD
        , SB_MM.発地2住所 = MM.発地2住所
        , SB_MM.着地2CD = MM.着地2CD
        , SB_MM.着地2住所 = MM.着地2住所
        , SB_MM.ChargeCD1 = MM.ChargeCD1
        , SB_MM.Charge通貨単位CD1 = MM.Charge通貨単位CD1
        , SB_MM.Charge単位CD1 = MM.Charge単位CD1
        , SB_MM.Charge単価1 = MM.Charge単価1
        , SB_MM.ChargeCD2 = MM.ChargeCD2
        , SB_MM.Charge通貨単位CD2 = MM.Charge通貨単位CD2
        , SB_MM.Charge単位CD2 = MM.Charge単位CD2
        , SB_MM.Charge単価2 = MM.Charge単価2
        , SB_MM.ChargeCD3 = MM.ChargeCD3
        , SB_MM.Charge通貨単位CD3 = MM.Charge通貨単位CD3
        , SB_MM.Charge単位CD3 = MM.Charge単位CD3
        , SB_MM.Charge単価3 = MM.Charge単価3
        , SB_MM.ChargeCD4 = MM.ChargeCD4
        , SB_MM.Charge通貨単位CD4 = MM.Charge通貨単位CD4
        , SB_MM.Charge単位CD4 = MM.Charge単位CD4
        , SB_MM.Charge単価4 = MM.Charge単価4
        , SB_MM.ChargeCD5 = MM.ChargeCD5
        , SB_MM.Charge通貨単位CD5 = MM.Charge通貨単位CD5
        , SB_MM.Charge単位CD5 = MM.Charge単位CD5
        , SB_MM.Charge単価5 = MM.Charge単価5
        , SB_MM.ChargeCD6 = MM.ChargeCD6
        , SB_MM.Charge通貨単位CD6 = MM.Charge通貨単位CD6
        , SB_MM.Charge単位CD6 = MM.Charge単位CD6
        , SB_MM.Charge単価6 = MM.Charge単価6
        , SB_MM.ChargeCD7 = MM.ChargeCD7
        , SB_MM.Charge通貨単位CD7 = MM.Charge通貨単位CD7
        , SB_MM.Charge単位CD7 = MM.Charge単位CD7
        , SB_MM.Charge単価7 = MM.Charge単価7
        , SB_MM.ChargeCD8 = MM.ChargeCD8
        , SB_MM.Charge通貨単位CD8 = MM.Charge通貨単位CD8
        , SB_MM.Charge単位CD8 = MM.Charge単位CD8
        , SB_MM.Charge単価8 = MM.Charge単価8
        , SB_MM.ChargeCD9 = MM.ChargeCD9
        , SB_MM.Charge通貨単位CD9 = MM.Charge通貨単位CD9
        , SB_MM.Charge単位CD9 = MM.Charge単位CD9
        , SB_MM.Charge単価9 = MM.Charge単価9
        , SB_MM.ChargeCD10 = MM.ChargeCD10
        , SB_MM.Charge通貨単位CD10 = MM.Charge通貨単位CD10
        , SB_MM.Charge単位CD10 = MM.Charge単位CD10
        , SB_MM.Charge単価10 = MM.Charge単価10
        , SB_MM.ChargeCD11 = MM.ChargeCD11
        , SB_MM.Charge通貨単位CD11 = MM.Charge通貨単位CD11
        , SB_MM.Charge単位CD11 = MM.Charge単位CD11
        , SB_MM.Charge単価11 = MM.Charge単価11
        , SB_MM.ChargeCD12 = MM.ChargeCD12
        , SB_MM.Charge通貨単位CD12 = MM.Charge通貨単位CD12
        , SB_MM.Charge単位CD12 = MM.Charge単位CD12
        , SB_MM.Charge単価12 = MM.Charge単価12
        , SB_MM.ChargeCD13 = MM.ChargeCD13
        , SB_MM.Charge通貨単位CD13 = MM.Charge通貨単位CD13
        , SB_MM.Charge単位CD13 = MM.Charge単位CD13
        , SB_MM.Charge単価13 = MM.Charge単価13
        , SB_MM.ChargeCD14 = MM.ChargeCD14
        , SB_MM.Charge通貨単位CD14 = MM.Charge通貨単位CD14
        , SB_MM.Charge単位CD14 = MM.Charge単位CD14
        , SB_MM.Charge単価14 = MM.Charge単価14
        , SB_MM.ChargeCD15 = MM.ChargeCD15
        , SB_MM.Charge通貨単位CD15 = MM.Charge通貨単位CD15
        , SB_MM.Charge単位CD15 = MM.Charge単位CD15
        , SB_MM.Charge単価15 = MM.Charge単価15
        , SB_MM.ChargeCD16 = MM.ChargeCD16
        , SB_MM.Charge通貨単位CD16 = MM.Charge通貨単位CD16
        , SB_MM.Charge単位CD16 = MM.Charge単位CD16
        , SB_MM.Charge単価16 = MM.Charge単価16
        , SB_MM.ChargeCD17 = MM.ChargeCD17
        , SB_MM.Charge通貨単位CD17 = MM.Charge通貨単位CD17
        , SB_MM.Charge単位CD17 = MM.Charge単位CD17
        , SB_MM.Charge単価17 = MM.Charge単価17
        , SB_MM.ChargeCD18 = MM.ChargeCD18
        , SB_MM.Charge通貨単位CD18 = MM.Charge通貨単位CD18
        , SB_MM.Charge単位CD18 = MM.Charge単位CD18
        , SB_MM.Charge単価18 = MM.Charge単価18
        , SB_MM.ChargeCD19 = MM.ChargeCD19
        , SB_MM.Charge通貨単位CD19 = MM.Charge通貨単位CD19
        , SB_MM.Charge単位CD19 = MM.Charge単位CD19
        , SB_MM.Charge単価19 = MM.Charge単価19
        , SB_MM.ChargeCD20 = MM.ChargeCD20
        , SB_MM.Charge通貨単位CD20 = MM.Charge通貨単位CD20
        , SB_MM.Charge単位CD20 = MM.Charge単位CD20
        , SB_MM.Charge単価20 = MM.Charge単価20
        , SB_MM.TTS通貨CD = MM.TTS通貨CD
        , SB_MM.TTS単価 = MM.TTS単価
        , SB_MM.BaseFreight通貨CD = MM.BaseFreight通貨CD
        , SB_MM.BaseFreight単価 = MM.BaseFreight単価
        , SB_MM.GRI通貨CD = MM.GRI通貨CD
        , SB_MM.GRI単価 = MM.GRI単価
        , SB_MM.FreeTime = MM.FreeTime
        , SB_MM.FreeTime備考 = MM.FreeTime備考
        , SB_MM.合計概算 = MM.合計概算
        , SB_MM.粗利 = MM.粗利
        , SB_MM.粗利率 = MM.粗利率
        , SB_MM.サーチャージ改定日 = MM.サーチャージ改定日
        , SB_MM.D_O_CHARGECD = MM.D_O_CHARGECD
        , SB_MM.D_O_CHARGE通貨単位CD = MM.D_O_CHARGE通貨単位CD
        , SB_MM.D_O_CHARGE単位CD = MM.D_O_CHARGE単位CD
        , SB_MM.D_O_CHARGE単価 = MM.D_O_CHARGE単価
        , SB_MM.FGC_LastModifier = @in_tanto
        , SB_MM.FGC_LastModifyDate = GETDATE()
    WHEN NOT MATCHED BY TARGET THEN
      INSERT
      (
           見積No, 管理No, 担当者CD, 処理区分
         , 成約NO, 成約NO枝番, 成約NO行, 貨物区分, 契約顧客区分, 請求先CD
         , 成約先状況1, 成約先状況2, 成約先状況3, 成約先状況4, 成約先状況5, 成約先状況6
         , 作業形態CD, 荷主CD, 契約期間開始日, 契約期間終了日
         , 発地CD, 船社CD, ルートCD, 着地CD
         , 請求項目CD, 請求項目通貨CD, 請求項目単位CD, 請求項目単価
         , 備考, 運送形態CD, 発地2CD, 発地2住所, 着地2CD, 着地2住所
         , ChargeCD1, Charge通貨単位CD1, Charge単位CD1, Charge単価1
         , ChargeCD2, Charge通貨単位CD2, Charge単位CD2, Charge単価2
         , ChargeCD3, Charge通貨単位CD3, Charge単位CD3, Charge単価3
         , ChargeCD4, Charge通貨単位CD4, Charge単位CD4, Charge単価4
         , ChargeCD5, Charge通貨単位CD5, Charge単位CD5, Charge単価5
         , ChargeCD6, Charge通貨単位CD6, Charge単位CD6, Charge単価6
         , ChargeCD7, Charge通貨単位CD7, Charge単位CD7, Charge単価7
         , ChargeCD8, Charge通貨単位CD8, Charge単位CD8, Charge単価8
         , ChargeCD9, Charge通貨単位CD9, Charge単位CD9, Charge単価9
         , ChargeCD10, Charge通貨単位CD10, Charge単位CD10, Charge単価10
         , ChargeCD11, Charge通貨単位CD11, Charge単位CD11, Charge単価11
         , ChargeCD12, Charge通貨単位CD12, Charge単位CD12, Charge単価12
         , ChargeCD13, Charge通貨単位CD13, Charge単位CD13, Charge単価13
         , ChargeCD14, Charge通貨単位CD14, Charge単位CD14, Charge単価14
         , ChargeCD15, Charge通貨単位CD15, Charge単位CD15, Charge単価15
         , ChargeCD16, Charge通貨単位CD16, Charge単位CD16, Charge単価16
         , ChargeCD17, Charge通貨単位CD17, Charge単位CD17, Charge単価17
         , ChargeCD18, Charge通貨単位CD18, Charge単位CD18, Charge単価18
         , ChargeCD19, Charge通貨単位CD19, Charge単位CD19, Charge単価19
         , ChargeCD20, Charge通貨単位CD20, Charge単位CD20, Charge単価20
         , TTS通貨CD, TTS単価, BaseFreight通貨CD, BaseFreight単価
         , GRI通貨CD, GRI単価, FreeTime, FreeTime備考
         , 合計概算, 粗利, 粗利率, サーチャージ改定日
         , D_O_CHARGECD, D_O_CHARGE通貨単位CD, D_O_CHARGE単位CD, D_O_CHARGE単価
         , FGC_CreateDate, FGC_LastModifier, FGC_LastModifyDate, FGC_Creator
      )
      VALUES
      (
           MM.見積No, MM.管理No, @in_tanto, MM.処理区分
         , MM.成約NO, MM.成約NO枝番, MM.成約NO行, MM.貨物区分, MM.契約顧客区分, MM.請求先CD
         , MM.成約先状況1, MM.成約先状況2, MM.成約先状況3, MM.成約先状況4, MM.成約先状況5, MM.成約先状況6
         , MM.作業形態CD, MM.荷主CD, MM.契約期間開始日, MM.契約期間終了日
         , MM.発地CD, MM.船社CD, MM.ルートCD, MM.着地CD
         , MM.請求項目CD, MM.請求項目通貨CD, MM.請求項目単位CD, MM.請求項目単価
         , MM.備考, MM.運送形態CD, MM.発地2CD, MM.発地2住所, MM.着地2CD, MM.着地2住所
         , MM.ChargeCD1, MM.Charge通貨単位CD1, MM.Charge単位CD1, MM.Charge単価1
         , MM.ChargeCD2, MM.Charge通貨単位CD2, MM.Charge単位CD2, MM.Charge単価2
         , MM.ChargeCD3, MM.Charge通貨単位CD3, MM.Charge単位CD3, MM.Charge単価3
         , MM.ChargeCD4, MM.Charge通貨単位CD4, MM.Charge単位CD4, MM.Charge単価4
         , MM.ChargeCD5, MM.Charge通貨単位CD5, MM.Charge単位CD5, MM.Charge単価5
         , MM.ChargeCD6, MM.Charge通貨単位CD6, MM.Charge単位CD6, MM.Charge単価6
         , MM.ChargeCD7, MM.Charge通貨単位CD7, MM.Charge単位CD7, MM.Charge単価7
         , MM.ChargeCD8, MM.Charge通貨単位CD8, MM.Charge単位CD8, MM.Charge単価8
         , MM.ChargeCD9, MM.Charge通貨単位CD9, MM.Charge単位CD9, MM.Charge単価9
         , MM.ChargeCD10, MM.Charge通貨単位CD10, MM.Charge単位CD10, MM.Charge単価10
         , MM.ChargeCD11, MM.Charge通貨単位CD11, MM.Charge単位CD11, MM.Charge単価11
         , MM.ChargeCD12, MM.Charge通貨単位CD12, MM.Charge単位CD12, MM.Charge単価12
         , MM.ChargeCD13, MM.Charge通貨単位CD13, MM.Charge単位CD13, MM.Charge単価13
         , MM.ChargeCD14, MM.Charge通貨単位CD14, MM.Charge単位CD14, MM.Charge単価14
         , MM.ChargeCD15, MM.Charge通貨単位CD15, MM.Charge単位CD15, MM.Charge単価15
         , MM.ChargeCD16, MM.Charge通貨単位CD16, MM.Charge単位CD16, MM.Charge単価16
         , MM.ChargeCD17, MM.Charge通貨単位CD17, MM.Charge単位CD17, MM.Charge単価17
         , MM.ChargeCD18, MM.Charge通貨単位CD18, MM.Charge単位CD18, MM.Charge単価18
         , MM.ChargeCD19, MM.Charge通貨単位CD19, MM.Charge単位CD19, MM.Charge単価19
         , MM.ChargeCD20, MM.Charge通貨単位CD20, MM.Charge単位CD20, MM.Charge単価20
         , MM.TTS通貨CD, MM.TTS単価, MM.BaseFreight通貨CD, MM.BaseFreight単価
         , MM.GRI通貨CD, MM.GRI単価, MM.FreeTime, MM.FreeTime備考
         , MM.合計概算, MM.粗利, MM.粗利率, MM.サーチャージ改定日
         , MM.D_O_CHARGECD, MM.D_O_CHARGE通貨単位CD, MM.D_O_CHARGE単位CD, MM.D_O_CHARGE単価
         , GETDATE(), @in_tanto, GETDATE(), @in_tanto
      )
    ;

	-- *** 更新処理 ***
    -- 変数
    DECLARE @更新対象件数 INT;
    SELECT
      @更新対象件数 = COUNT(*)
    FROM 
      T_見積明細情報LCL
	WHERE
	  成約NO IN (SELECT value FROM STRING_SPLIT(@in_seiyaku_no, ','));

	-- T_見積明細情報の更新
    UPDATE
      T_見積明細情報LCL
    SET
        連携状態FLG = '2'
	  , 担当者CD = @in_tanto
      , FGC_LastModifier = @in_tanto
      , FGC_LastModifyDate= GETDATE()
    WHERE
      成約NO IN (SELECT value FROM STRING_SPLIT(@in_seiyaku_no, ','))
      AND FGC_LastModifyDate < @in_haitaDate;
    
	DECLARE @更新件数 INT;
	SET @更新件数 = @@ROWCOUNT;
	-- T_見積明細情報が変更されている場合は、排他エラーとして終了
    IF @更新件数 <> @更新対象件数
    BEGIN
      SET @out_return = 0;  -- 異常終了
      SET @out_message = '排他エラー' + '(更新対象件数:' + CONVERT(NVARCHAR, @更新対象件数) + ', 更新件数:' + CONVERT(NVARCHAR, @更新件数) + ')';
      RETURN;
    END;

    SET @out_return = 1;  -- 正常終了
  END TRY  
  BEGIN CATCH 
    SET @out_return = 0;  -- 異常終了
	SET @out_message = ERROR_MESSAGE();
  END CATCH;
END;
GO


