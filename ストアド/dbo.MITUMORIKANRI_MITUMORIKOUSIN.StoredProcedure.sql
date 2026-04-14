USE [testfg]
GO

/****** Object:  StoredProcedure [dbo].[MITUMORIKANRI_MITUMORIKOUSIN]    Script Date: 2025/10/29 17:57:03 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

/**************************************************************
'*機能：①WK_見積明細情報からT_見積情報明細を作成及び前詰処理
'*      ②画面の情報からT_見積条件情報を追加・更新・削除
'*
'*
'*作成者：H.N
'*作成日：2024/08/14
'*更新日：
'**************************************************************/


CREATE PROCEDURE [dbo].[MITUMORIKANRI_MITUMORIKOUSIN]
-- 明細情報 
  @jouken_all_jsonstring NVARCHAR(MAX)
-- @jouken_upd_jsonstring NVARCHAR(MAX)
-- @jouken_del_jsonstring NVARCHAR(MAX)
, @deteil_del_jsonstring NVARCHAR(MAX)   -- 削除データのみ
, @deteil_upd_jsonstring NVARCHAR(MAX)   -- 変更以外の全データが入っている。
, @in_mitumori_no NVARCHAR(14)
, @in_tanto NVARCHAR(500)
, @in_haitaDate DATETIME
, @in_WK_管理NO NVARCHAR(36)

, @out_return BIT OUTPUT
, @out_message NVARCHAR(MAX) OUTPUT
AS
BEGIN
  BEGIN TRY
/*
declare @errmsg nvarchar(max)
EXECUTE [loopback].[TESTSYSTEM].[dbo].[P_INS_T_SYSTEM_LOG] 1 , 'Start'  ,'' ,''
set @errmsg = ' @WK_管理NO:' +  @in_WK_管理NO
EXECUTE [loopback].[TESTSYSTEM].[dbo].[P_INS_T_SYSTEM_LOG] 1 , @errmsg  ,'' ,''
set @errmsg = @deteil_upd_jsonstring 
EXECUTE [loopback].[TESTSYSTEM].[dbo].[P_INS_T_SYSTEM_LOG] 1 , @errmsg  ,'' ,''

declare @errmsg nvarchar(max)
EXECUTE [loopback].[TESTSYSTEM].[dbo].[P_INS_T_SYSTEM_LOG] 1 , 'Start'  ,'' ,''
set @errmsg = @jouken_all_jsonstring
EXECUTE [loopback].[TESTSYSTEM].[dbo].[P_INS_T_SYSTEM_LOG] 1 , @errmsg  ,'' ,''
*/

    
    --** 一時テーブル格納処理 開始 **-- 

	 -- 画面の情報をセット
    IF OBJECT_ID(N'tempdb.. #TEMP_DETAIL_UPD_JSON', N'U') IS NOT NULL
      DROP TABLE  #TEMP_DETAIL_UPD_JSON;
    CREATE TABLE  #TEMP_DETAIL_UPD_JSON
    ( 
        [管理NO] NVARCHAR(36)
      , [処理区分] NVARCHAR(4)
      , [仕入売価] NVARCHAR(5)
      , [契約期間開始日] date
      , [契約期間終了日] date
      , [発地CD] NVARCHAR(5)
      , [着地CD] NVARCHAR(5)
      , [船社CD] NVARCHAR(3)
      , [FREETIME] NVARCHAR(10)
      , [ルートCD] NVARCHAR(5)
      , [コンテナタイプ] NVARCHAR(4)
	  , [請求項目通貨CD] NVARCHAR(4)
      , [請求項目単価] DECIMAL(12, 0)
      , [合計概算] DECIMAL(12, 0)
      , [BASEFREIGHT通貨CD] NVARCHAR(4)
      , [BASEFREIGHT単価] DECIMAL(12, 0)
      , [GRI通貨CD] NVARCHAR(4)
      , [GRI単価] DECIMAL(12, 0)
      , [D_O_CHARGE単位CD] NVARCHAR(4)
      , [D_O_CHARGE通貨単位CD] NVARCHAR(4)
      , [D_O_CHARGE単価] DECIMAL(12, 0)
      , [CHARGE単位CD1] NVARCHAR(4)
      , [CHARGE通貨単位CD1] NVARCHAR(4)
      , [CHARGE単価1] DECIMAL(12, 0)
      , [CHARGE単位CD2] NVARCHAR(4)
      , [CHARGE通貨単位CD2] NVARCHAR(4)
      , [CHARGE単価2] DECIMAL(12, 0)
      , [CHARGE単位CD3] NVARCHAR(4)
      , [CHARGE通貨単位CD3] NVARCHAR(4)
      , [CHARGE単価3] DECIMAL(12, 0)
      , [CHARGE単位CD4] NVARCHAR(4)
      , [CHARGE通貨単位CD4] NVARCHAR(4)
      , [CHARGE単価4] DECIMAL(12, 0)
      , [CHARGE単位CD5] NVARCHAR(4)
      , [CHARGE通貨単位CD5] NVARCHAR(4)
      , [CHARGE単価5] DECIMAL(12, 0)
      , [CHARGE単位CD6] NVARCHAR(4)
      , [CHARGE通貨単位CD6] NVARCHAR(4)
      , [CHARGE単価6] DECIMAL(12, 0)
      , [CHARGE単位CD7] NVARCHAR(4)
      , [CHARGE通貨単位CD7] NVARCHAR(4)
      , [CHARGE単価7] DECIMAL(12, 0)
      , [CHARGE単位CD8] NVARCHAR(4)
      , [CHARGE通貨単位CD8] NVARCHAR(4)
      , [CHARGE単価8] DECIMAL(12, 0)
      , [CHARGE単位CD9] NVARCHAR(4)
      , [CHARGE通貨単位CD9] NVARCHAR(4)
      , [CHARGE単価9] DECIMAL(12, 0)
      , [CHARGE単位CD10] NVARCHAR(4)
      , [CHARGE通貨単位CD10] NVARCHAR(4)
      , [CHARGE単価10] DECIMAL(12, 0)
      , [CHARGE単位CD11] NVARCHAR(4)
      , [CHARGE通貨単位CD11] NVARCHAR(4)
      , [CHARGE単価11] DECIMAL(12, 0)
      , [CHARGE単位CD12] NVARCHAR(4)
      , [CHARGE通貨単位CD12] NVARCHAR(4)
      , [CHARGE単価12] DECIMAL(12, 0)
      , [CHARGE単位CD13] NVARCHAR(4)
      , [CHARGE通貨単位CD13] NVARCHAR(4)
      , [CHARGE単価13] DECIMAL(12, 0)
      , [CHARGE単位CD14] NVARCHAR(4)
      , [CHARGE通貨単位CD14] NVARCHAR(4)
      , [CHARGE単価14] DECIMAL(12, 0)
      , [CHARGE単位CD15] NVARCHAR(4)
      , [CHARGE通貨単位CD15] NVARCHAR(4)
      , [CHARGE単価15] DECIMAL(12, 0)
      , [CHARGE単位CD16] NVARCHAR(4)
      , [CHARGE通貨単位CD16] NVARCHAR(4)
      , [CHARGE単価16] DECIMAL(12, 0)
      , [CHARGE単位CD17] NVARCHAR(4)
      , [CHARGE通貨単位CD17] NVARCHAR(4)
      , [CHARGE単価17] DECIMAL(12, 0)
      , [CHARGE単位CD18] NVARCHAR(4)
      , [CHARGE通貨単位CD18] NVARCHAR(4)
      , [CHARGE単価18] DECIMAL(12, 0)
      , [CHARGE単位CD19] NVARCHAR(4)
      , [CHARGE通貨単位CD19] NVARCHAR(4)
      , [CHARGE単価19] DECIMAL(12, 0)
      , [CHARGE単位CD20] NVARCHAR(4)
      , [CHARGE通貨単位CD20] NVARCHAR(4)
      , [CHARGE単価20] DECIMAL(12, 0)
      , [FREETIME備考] NVARCHAR(100)
      , [サーチャージ改定日] date
      , [TTS通貨CD] NVARCHAR(4)
      , [TTS単価] DECIMAL(12, 0)
      , [粗利] DECIMAL(12, 0)
      , [粗利率] DECIMAL(5, 2)
      , [備考] NVARCHAR(100)
      , [CHARGECD1] NVARCHAR(4)
      , [CHARGECD2] NVARCHAR(4)
      , [CHARGECD3] NVARCHAR(4)
      , [CHARGECD4] NVARCHAR(4)
      , [CHARGECD5] NVARCHAR(4)
      , [CHARGECD6] NVARCHAR(4)
      , [CHARGECD7] NVARCHAR(4)
      , [CHARGECD8] NVARCHAR(4)
      , [CHARGECD9] NVARCHAR(4)
      , [CHARGECD10] NVARCHAR(4)
      , [CHARGECD11] NVARCHAR(4)
      , [CHARGECD12] NVARCHAR(4)
      , [CHARGECD13] NVARCHAR(4)
      , [CHARGECD14] NVARCHAR(4)
      , [CHARGECD15] NVARCHAR(4)
      , [CHARGECD16] NVARCHAR(4)
      , [CHARGECD17] NVARCHAR(4)
      , [CHARGECD18] NVARCHAR(4)
      , [CHARGECD19] NVARCHAR(4)
      , [CHARGECD20] NVARCHAR(4)
	  , [請求先CD] NVARCHAR(10)
	  , [荷主CD] NVARCHAR(10)
	  , [成約先状況1] NVARCHAR(50)
	  , [成約先状況2] NVARCHAR(50)
	  , [成約先状況3] NVARCHAR(50)
	  , [成約先状況4] NVARCHAR(50)
	  , [成約先状況5] NVARCHAR(50)
	  , [成約先状況6] NVARCHAR(50)
      , [登録対象] NVARCHAR(1)
      , [連携状態FLG] NVARCHAR(1)

      , [成約NO]     NVARCHAR(12)
      , [成約NO枝番] NVARCHAR(4)
      , [成約NO行番] NVARCHAR(2)
      , [請求項目CD] NVARCHAR(4)
      , [請求項目単位CD] NVARCHAR(4)
      , [作業形態CD] NVARCHAR(4)
      , [貨物区分] NVARCHAR(1)
      , [契約顧客区分] NVARCHAR(1)

    );
    
    -- 一時テーブルにJSONデータ展開
    INSERT INTO  #TEMP_DETAIL_UPD_JSON

    SELECT
        [管理NO]
      , [処理区分]
      , [仕入売価]
      -- 日付⇒Jsonはシリアル値で渡される為、シリアル値を変換が必要
      -- ExcelとSQLServerでは、シリアル値の基準値にズレがあるため、-2としている。
      , IIF([契約期間開始日] IS NULL, NULL ,CONVERT(DATE, CONVERT(DATETIME, [契約期間開始日] - 2)))
      , IIF([契約期間終了日] IS NULL, NULL ,CONVERT(DATE, CONVERT(DATETIME, [契約期間終了日] - 2)))
      , [発地CD]
      , [着地CD]
      , [船社CD]
      , [FREETIME]
      , [ルートCD]
      , [コンテナタイプ]
	  , [請求項目通貨CD]
      , [請求項目単価]
      , [合計概算]
      , [BASEFREIGHT通貨CD]
      , [BASEFREIGHT単価]
      , [GRI通貨CD]
      , [GRI単価]
      , [D_O_CHARGE単位CD]
      , [D_O_CHARGE通貨単位CD]
      , [D_O_CHARGE単価]
      , [CHARGE単位CD1]
      , [CHARGE通貨単位CD1]
      , [CHARGE単価1]
      , [CHARGE単位CD2]
      , [CHARGE通貨単位CD2]
      , [CHARGE単価2]
      , [CHARGE単位CD3]
      , [CHARGE通貨単位CD3]
      , [CHARGE単価3]
      , [CHARGE単位CD4]
      , [CHARGE通貨単位CD4]
      , [CHARGE単価4]
      , [CHARGE単位CD5]
      , [CHARGE通貨単位CD5]
      , [CHARGE単価5]
      , [CHARGE単位CD6]
      , [CHARGE通貨単位CD6]
      , [CHARGE単価6]
      , [CHARGE単位CD7]
      , [CHARGE通貨単位CD7]
      , [CHARGE単価7]
      , [CHARGE単位CD8]
      , [CHARGE通貨単位CD8]
      , [CHARGE単価8]
      , [CHARGE単位CD9]
      , [CHARGE通貨単位CD9]
      , [CHARGE単価9]
      , [CHARGE単位CD10]
      , [CHARGE通貨単位CD10]
      , [CHARGE単価10]
      , [CHARGE単位CD11]
      , [CHARGE通貨単位CD11]
      , [CHARGE単価11]
      , [CHARGE単位CD12]
      , [CHARGE通貨単位CD12]
      , [CHARGE単価12]
      , [CHARGE単位CD13]
      , [CHARGE通貨単位CD13]
      , [CHARGE単価13]
      , [CHARGE単位CD14]
      , [CHARGE通貨単位CD14]
      , [CHARGE単価14]
      , [CHARGE単位CD15]
      , [CHARGE通貨単位CD15]
      , [CHARGE単価15]
      , [CHARGE単位CD16]
      , [CHARGE通貨単位CD16]
      , [CHARGE単価16]
      , [CHARGE単位CD17]
      , [CHARGE通貨単位CD17]
      , [CHARGE単価17]
      , [CHARGE単位CD18]
      , [CHARGE通貨単位CD18]
      , [CHARGE単価18]
      , [CHARGE単位CD19]
      , [CHARGE通貨単位CD19]
      , [CHARGE単価19]
      , [CHARGE単位CD20]
      , [CHARGE通貨単位CD20]
      , [CHARGE単価20]
      , [FREETIME備考]
      -- 日付⇒Jsonはシリアル値で渡される為、シリアル値を変換が必要
      -- ExcelとSQLServerでは、シリアル値の基準値にズレがあるため、-2としている。
      , IIF([サーチャージ改定日] IS NULL, NULL ,CONVERT(DATE, CONVERT(DATETIME, [サーチャージ改定日] - 2)))
      , [TTS通貨CD]
      , [TTS単価]
      , [粗利]
      , [粗利率]
      , [備考]
      , [CHARGECD1]
      , [CHARGECD2]
      , [CHARGECD3]
      , [CHARGECD4]
      , [CHARGECD5]
      , [CHARGECD6]
      , [CHARGECD7]
      , [CHARGECD8]
      , [CHARGECD9]
      , [CHARGECD10]
      , [CHARGECD11]
      , [CHARGECD12]
      , [CHARGECD13]
      , [CHARGECD14]
      , [CHARGECD15]
      , [CHARGECD16]
      , [CHARGECD17]
      , [CHARGECD18]
      , [CHARGECD19]
      , [CHARGECD20]
	  , [請求先CD]
	  , [荷主CD]
	  , [成約先状況1]
	  , [成約先状況2]
	  , [成約先状況3]
	  , [成約先状況4]
	  , [成約先状況5]
	  , [成約先状況6]
      , [登録対象]
      , [連携状態FLG]

      , [成約NO]    
      , [成約NO枝番]
      , [成約NO行番]
      , [請求項目CD]
      , [請求項目単位CD]
      , [作業形態CD]
      , [貨物区分]
      , [契約顧客区分]

    FROM
      OPENJSON(@deteil_upd_jsonstring) 
    WITH
    (
        [管理NO] NVARCHAR(36)                    '$."画面_管理NO"'
      , [処理区分] NVARCHAR(4)                   '$."処理区分"'
      , [仕入売価] NVARCHAR(5)                   '$."仕入売価"'
      , [契約期間開始日] int                     '$."適用開始日SB"'
      , [契約期間終了日] int                     '$."適用終了日SB"'
      , [発地CD] NVARCHAR(5)                     '$."発地"'
      , [着地CD] NVARCHAR(5)                     '$."着地"'
      , [船社CD] NVARCHAR(3)                     '$."船社"'
      , [FREETIME] NVARCHAR(10)                  '$."FREETIME"'
      , [ルートCD] NVARCHAR(5)                   '$."ルートCD"'
      , [コンテナタイプ] NVARCHAR(4)             '$."コンテナタイプ"'
	  , [請求項目通貨CD] NVARCHAR(4)             '$."請求項目通貨CD"'
      , [請求項目単価] DECIMAL(12, 0)            '$."請求項目単価"'
      , [合計概算] DECIMAL(12, 0)                '$."合計概算"'
      , [BASEFREIGHT通貨CD] NVARCHAR(4)          '$."BASEFREIGHT通貨"'
      , [BASEFREIGHT単価] DECIMAL(12, 0)         '$."BASEFREIGHT単価"'
      , [GRI通貨CD] NVARCHAR(4)                  '$."GRI通貨"'
      , [GRI単価] DECIMAL(12, 0)                 '$."GRI単価"'
      , [D_O_CHARGE単位CD] NVARCHAR(4)           '$."D_O_CHARGE単位CD"'
      , [D_O_CHARGE通貨単位CD] NVARCHAR(4)       '$."D_O_CHARGE通貨単位CD"'
      , [D_O_CHARGE単価] DECIMAL(12, 0)          '$."D_O_CHARGE単価"'
      , [CHARGE単位CD1] NVARCHAR(4)              '$."CHARGE単位CD1"'
      , [CHARGE通貨単位CD1] NVARCHAR(4)          '$."CHARGE通貨単位CD1"'
      , [CHARGE単価1] DECIMAL(12, 0)             '$."CHARGE単価1"'
      , [CHARGE単位CD2] NVARCHAR(4)              '$."CHARGE単位CD2"'
      , [CHARGE通貨単位CD2] NVARCHAR(4)          '$."CHARGE通貨単位CD2"'
      , [CHARGE単価2] DECIMAL(12, 0)             '$."CHARGE単価2"'
      , [CHARGE単位CD3] NVARCHAR(4)              '$."CHARGE単位CD3"'
      , [CHARGE通貨単位CD3] NVARCHAR(4)          '$."CHARGE通貨単位CD3"'
      , [CHARGE単価3] DECIMAL(12, 0)             '$."CHARGE単価3"'
      , [CHARGE単位CD4] NVARCHAR(4)              '$."CHARGE単位CD4"'
      , [CHARGE通貨単位CD4] NVARCHAR(4)          '$."CHARGE通貨単位CD4"'
      , [CHARGE単価4] DECIMAL(12, 0)             '$."CHARGE単価4"'
      , [CHARGE単位CD5] NVARCHAR(4)              '$."CHARGE単位CD5"'
      , [CHARGE通貨単位CD5] NVARCHAR(4)          '$."CHARGE通貨単位CD5"'
      , [CHARGE単価5] DECIMAL(12, 0)             '$."CHARGE単価5"'
      , [CHARGE単位CD6] NVARCHAR(4)              '$."CHARGE単位CD6"'
      , [CHARGE通貨単位CD6] NVARCHAR(4)          '$."CHARGE通貨単位CD6"'
      , [CHARGE単価6] DECIMAL(12, 0)             '$."CHARGE単価6"'
      , [CHARGE単位CD7] NVARCHAR(4)              '$."CHARGE単位CD7"'
      , [CHARGE通貨単位CD7] NVARCHAR(4)          '$."CHARGE通貨単位CD7"'
      , [CHARGE単価7] DECIMAL(12, 0)             '$."CHARGE単価7"'
      , [CHARGE単位CD8] NVARCHAR(4)              '$."CHARGE単位CD8"'
      , [CHARGE通貨単位CD8] NVARCHAR(4)          '$."CHARGE通貨単位CD8"'
      , [CHARGE単価8] DECIMAL(12, 0)             '$."CHARGE単価8"'
      , [CHARGE単位CD9] NVARCHAR(4)              '$."CHARGE単位CD9"'
      , [CHARGE通貨単位CD9] NVARCHAR(4)          '$."CHARGE通貨単位CD9"'
      , [CHARGE単価9] DECIMAL(12, 0)             '$."CHARGE単価9"'
      , [CHARGE単位CD10] NVARCHAR(4)             '$."CHARGE単位CD10"'
      , [CHARGE通貨単位CD10] NVARCHAR(4)         '$."CHARGE通貨単位CD10"'
      , [CHARGE単価10] DECIMAL(12, 0)            '$."CHARGE単価10"'
      , [CHARGE単位CD11] NVARCHAR(4)             '$."CHARGE単位CD11"'
      , [CHARGE通貨単位CD11] NVARCHAR(4)         '$."CHARGE通貨単位CD11"'
      , [CHARGE単価11] DECIMAL(12, 0)            '$."CHARGE単価11"'
      , [CHARGE単位CD12] NVARCHAR(4)             '$."CHARGE単位CD12"'
      , [CHARGE通貨単位CD12] NVARCHAR(4)         '$."CHARGE通貨単位CD12"'
      , [CHARGE単価12] DECIMAL(12, 0)            '$."CHARGE単価12"'
      , [CHARGE単位CD13] NVARCHAR(4)             '$."CHARGE単位CD13"'
      , [CHARGE通貨単位CD13] NVARCHAR(4)         '$."CHARGE通貨単位CD13"'
      , [CHARGE単価13] DECIMAL(12, 0)            '$."CHARGE単価13"'
      , [CHARGE単位CD14] NVARCHAR(4)             '$."CHARGE単位CD14"'
      , [CHARGE通貨単位CD14] NVARCHAR(4)         '$."CHARGE通貨単位CD14"'
      , [CHARGE単価14] DECIMAL(12, 0)            '$."CHARGE単価14"'
      , [CHARGE単位CD15] NVARCHAR(4)             '$."CHARGE単位CD15"'
      , [CHARGE通貨単位CD15] NVARCHAR(4)         '$."CHARGE通貨単位CD15"'
      , [CHARGE単価15] DECIMAL(12, 0)            '$."CHARGE単価15"'
      , [CHARGE単位CD16] NVARCHAR(4)             '$."CHARGE単位CD16"'
      , [CHARGE通貨単位CD16] NVARCHAR(4)         '$."CHARGE通貨単位CD16"'
      , [CHARGE単価16] DECIMAL(12, 0)            '$."CHARGE単価16"'
      , [CHARGE単位CD17] NVARCHAR(4)             '$."CHARGE単位CD17"'
      , [CHARGE通貨単位CD17] NVARCHAR(4)         '$."CHARGE通貨単位CD17"'
      , [CHARGE単価17] DECIMAL(12, 0)            '$."CHARGE単価17"'
      , [CHARGE単位CD18] NVARCHAR(4)             '$."CHARGE単位CD18"'
      , [CHARGE通貨単位CD18] NVARCHAR(4)         '$."CHARGE通貨単位CD18"'
      , [CHARGE単価18] DECIMAL(12, 0)            '$."CHARGE単価18"'
      , [CHARGE単位CD19] NVARCHAR(4)             '$."CHARGE単位CD19"'
      , [CHARGE通貨単位CD19] NVARCHAR(4)         '$."CHARGE通貨単位CD19"'
      , [CHARGE単価19] DECIMAL(12, 0)            '$."CHARGE単価19"'
      , [CHARGE単位CD20] NVARCHAR(4)             '$."CHARGE単位CD20"'
      , [CHARGE通貨単位CD20] NVARCHAR(4)         '$."CHARGE通貨単位CD20"'
      , [CHARGE単価20] DECIMAL(12, 0)            '$."CHARGE単価20"'
      , [FREETIME備考] NVARCHAR(100)             '$."FREETIME備考"'
      , [サーチャージ改定日] int                 '$."サーチャージ改定日"'
      , [TTS通貨CD] NVARCHAR(4)                  '$."TTS通貨"'
      , [TTS単価] DECIMAL(12, 0)                 '$."TTS単価"'
      , [粗利] DECIMAL(12, 0)                    '$."粗利"'
      , [粗利率] DECIMAL(5, 2)                   '$."粗利率"'
      , [備考] NVARCHAR(100)                     '$."備考"'
      , [CHARGECD1] NVARCHAR(4)                  '$."CHARGECD01"'
      , [CHARGECD2] NVARCHAR(4)                  '$."CHARGECD02"'
      , [CHARGECD3] NVARCHAR(4)                  '$."CHARGECD03"'
      , [CHARGECD4] NVARCHAR(4)                  '$."CHARGECD04"'
      , [CHARGECD5] NVARCHAR(4)                  '$."CHARGECD05"'
      , [CHARGECD6] NVARCHAR(4)                  '$."CHARGECD06"'
      , [CHARGECD7] NVARCHAR(4)                  '$."CHARGECD07"'
      , [CHARGECD8] NVARCHAR(4)                  '$."CHARGECD08"'
      , [CHARGECD9] NVARCHAR(4)                  '$."CHARGECD09"'
      , [CHARGECD10] NVARCHAR(4)                 '$."CHARGECD10"'
      , [CHARGECD11] NVARCHAR(4)                 '$."CHARGECD11"'
      , [CHARGECD12] NVARCHAR(4)                 '$."CHARGECD12"'
      , [CHARGECD13] NVARCHAR(4)                 '$."CHARGECD13"'
      , [CHARGECD14] NVARCHAR(4)                 '$."CHARGECD14"'
      , [CHARGECD15] NVARCHAR(4)                 '$."CHARGECD15"'
      , [CHARGECD16] NVARCHAR(4)                 '$."CHARGECD16"'
      , [CHARGECD17] NVARCHAR(4)                 '$."CHARGECD17"'
      , [CHARGECD18] NVARCHAR(4)                 '$."CHARGECD18"'
      , [CHARGECD19] NVARCHAR(4)                 '$."CHARGECD19"'
      , [CHARGECD20] NVARCHAR(4)                 '$."CHARGECD20"'
	  , [請求先CD] NVARCHAR(10)                  '$."請求先CD"'
	  , [荷主CD] NVARCHAR(10)                    '$."荷主CD"'
	  , [成約先状況1] NVARCHAR(50)				 '$."成約先状況1"'
	  , [成約先状況2] NVARCHAR(50)				 '$."成約先状況2"'
	  , [成約先状況3] NVARCHAR(50)				 '$."成約先状況3"'
	  , [成約先状況4] NVARCHAR(50)				 '$."成約先状況4"'
	  , [成約先状況5] NVARCHAR(50)				 '$."成約先状況5"'
	  , [成約先状況6] NVARCHAR(50)				 '$."成約先状況6"'
      , [登録対象] NVARCHAR(1)   				 '$."登録対象"'
      , [連携状態FLG] NVARCHAR(1) 				 '$."連携状態FLG"'

      , [成約NO]     NVARCHAR(12)  				 '$."成約NO"'
      , [成約NO枝番] NVARCHAR(4)  				 '$."成約NO枝番"'
      , [成約NO行番] NVARCHAR(2)  				 '$."成約NO行番"'
      , [請求項目CD] NVARCHAR(4)  				 '$."請求項目CD"'
      , [請求項目単位CD] NVARCHAR(4)			 '$."請求項目単位CD"'
      , [作業形態CD] NVARCHAR(4)				 '$."作業形態CD"'
      , [貨物区分] NVARCHAR(1)                   '$."貨物区分"' 
      , [契約顧客区分] NVARCHAR(1)               '$."契約顧客区分"'

      )
    WHERE
        [登録対象] = '1';



    -- ☆WK_見積明細情報 更新処理(画面の情報を反映させる)

    -- ☆WK_見積明細情報 更新処理(画面の情報を反映させる)
    UPDATE W
       SET 
--           [WK_管理NO]
--          ,[使用ユーザ]
--          ,[仕入売価]
--          ,[管理NO]
--          ,[担当者CD]
           [処理区分]             = T.[処理区分]
          ,[成約NO]               = T.[成約NO]
          ,[成約NO枝番]           = T.[成約NO枝番]
          ,[成約NO行番]           = T.[成約NO行番] 
          ,[貨物区分]             = T.[貨物区分]
          ,[契約顧客区分]         = T.[契約顧客区分]
          ,[請求先CD]             = T.[請求先CD]
          ,[成約先状況1]          = T.[成約先状況1]
          ,[成約先状況2]          = T.[成約先状況2]
          ,[成約先状況3]          = T.[成約先状況3]
          ,[成約先状況4]          = T.[成約先状況4]
          ,[成約先状況5]          = T.[成約先状況5]
          ,[成約先状況6]          = T.[成約先状況6]
          ,[作業形態CD]           = T.[作業形態CD]
          ,[荷主CD]               = T.[荷主CD]
          ,[契約期間開始日]       = T.[契約期間開始日]
          ,[契約期間終了日]       = T.[契約期間終了日]
          ,[発地CD]               = T.[発地CD]
          ,[船社CD]               = T.[船社CD]
          ,[ルートCD]             = T.[ルートCD]
          ,[着地CD]               = T.[着地CD]
          ,[請求項目CD]           = T.[請求項目CD]
          ,[請求項目通貨CD]       = T.[請求項目通貨CD]
          ,[請求項目単位CD]       = T.[請求項目単位CD]
          ,[請求項目単価]         = T.[請求項目単価]
          ,[備考]                 = T.[備考]
          ,[運送形態CD]           = NULL
          ,[発地2CD]              = NULL
          ,[発地2住所]            = NULL
          ,[着地2CD]              = NULL
          ,[着地2住所]            = NULL
          ,[CHARGECD1]            =  T.[CHARGECD1]
          ,[CHARGE通貨単位CD1]    =  T.[CHARGE通貨単位CD1]
          ,[CHARGE単位CD1]        =  T.[CHARGE単位CD1]
          ,[CHARGE単価1]          =  T.[CHARGE単価1]
          ,[CHARGECD2]            =  T.[CHARGECD2]
          ,[CHARGE通貨単位CD2]    =  T.[CHARGE通貨単位CD2]
          ,[CHARGE単位CD2]        =  T.[CHARGE単位CD2]
          ,[CHARGE単価2]          =  T.[CHARGE単価2]
          ,[CHARGECD3]            =  T.[CHARGECD3]
          ,[CHARGE通貨単位CD3]    =  T.[CHARGE通貨単位CD3]
          ,[CHARGE単位CD3]        =  T.[CHARGE単位CD3]
          ,[CHARGE単価3]          =  T.[CHARGE単価3]
          ,[CHARGECD4]            =  T.[CHARGECD4]
          ,[CHARGE通貨単位CD4]    =  T.[CHARGE通貨単位CD4]
          ,[CHARGE単位CD4]        =  T.[CHARGE単位CD4]
          ,[CHARGE単価4]          =  T.[CHARGE単価4]
          ,[CHARGECD5]            =  T.[CHARGECD5]
          ,[CHARGE通貨単位CD5]    =  T.[CHARGE通貨単位CD5]
          ,[CHARGE単位CD5]        =  T.[CHARGE単位CD5]
          ,[CHARGE単価5]          =  T.[CHARGE単価5]
          ,[CHARGECD6]            =  T.[CHARGECD6]
          ,[CHARGE通貨単位CD6]    =  T.[CHARGE通貨単位CD6]
          ,[CHARGE単位CD6]        =  T.[CHARGE単位CD6]
          ,[CHARGE単価6]          =  T.[CHARGE単価6]
          ,[CHARGECD7]            =  T.[CHARGECD7]
          ,[CHARGE通貨単位CD7]    =  T.[CHARGE通貨単位CD7]
          ,[CHARGE単位CD7]        =  T.[CHARGE単位CD7]
          ,[CHARGE単価7]          =  T.[CHARGE単価7]
          ,[CHARGECD8]            =  T.[CHARGECD8]
          ,[CHARGE通貨単位CD8]    =  T.[CHARGE通貨単位CD8]
          ,[CHARGE単位CD8]        =  T.[CHARGE単位CD8]
          ,[CHARGE単価8]          =  T.[CHARGE単価8]
          ,[CHARGECD9]            =  T.[CHARGECD9]
          ,[CHARGE通貨単位CD9]    =  T.[CHARGE通貨単位CD9]
          ,[CHARGE単位CD9]        =  T.[CHARGE単位CD9]
          ,[CHARGE単価9]          =  T.[CHARGE単価9]
          ,[CHARGECD10]           =  T.[CHARGECD10]
          ,[CHARGE通貨単位CD10]   =  T.[CHARGE通貨単位CD10]
          ,[CHARGE単位CD10]       =  T.[CHARGE単位CD10]
          ,[CHARGE単価10]         =  T.[CHARGE単価10]
          ,[CHARGECD11]           =  T.[CHARGECD11]
          ,[CHARGE通貨単位CD11]   =  T.[CHARGE通貨単位CD11]
          ,[CHARGE単位CD11]       =  T.[CHARGE単位CD11]
          ,[CHARGE単価11]         =  T.[CHARGE単価11]
          ,[CHARGECD12]           =  T.[CHARGECD12]
          ,[CHARGE通貨単位CD12]   =  T.[CHARGE通貨単位CD12]
          ,[CHARGE単位CD12]       =  T.[CHARGE単位CD12]
          ,[CHARGE単価12]         =  T.[CHARGE単価12]
          ,[CHARGECD13]           =  T.[CHARGECD13]
          ,[CHARGE通貨単位CD13]   =  T.[CHARGE通貨単位CD13]
          ,[CHARGE単位CD13]       =  T.[CHARGE単位CD13]
          ,[CHARGE単価13]         =  T.[CHARGE単価13]
          ,[CHARGECD14]           =  T.[CHARGECD14]
          ,[CHARGE通貨単位CD14]   =  T.[CHARGE通貨単位CD14]
          ,[CHARGE単位CD14]       =  T.[CHARGE単位CD14]
          ,[CHARGE単価14]         =  T.[CHARGE単価14]
          ,[CHARGECD15]           =  T.[CHARGECD15]
          ,[CHARGE通貨単位CD15]   =  T.[CHARGE通貨単位CD15]
          ,[CHARGE単位CD15]       =  T.[CHARGE単位CD15]
          ,[CHARGE単価15]         =  T.[CHARGE単価15]
          ,[CHARGECD16]           =  T.[CHARGECD16]
          ,[CHARGE通貨単位CD16]   =  T.[CHARGE通貨単位CD16]
          ,[CHARGE単位CD16]       =  T.[CHARGE単位CD16]
          ,[CHARGE単価16]         =  T.[CHARGE単価16]
          ,[CHARGECD17]           =  T.[CHARGECD17]
          ,[CHARGE通貨単位CD17]   =  T.[CHARGE通貨単位CD17]
          ,[CHARGE単位CD17]       =  T.[CHARGE単位CD17]
          ,[CHARGE単価17]         =  T.[CHARGE単価17]
          ,[CHARGECD18]           =  T.[CHARGECD18]
          ,[CHARGE通貨単位CD18]   =  T.[CHARGE通貨単位CD18]
          ,[CHARGE単位CD18]       =  T.[CHARGE単位CD18]
          ,[CHARGE単価18]         =  T.[CHARGE単価18]
          ,[CHARGECD19]           =  T.[CHARGECD19]
          ,[CHARGE通貨単位CD19]   =  T.[CHARGE通貨単位CD19]
          ,[CHARGE単位CD19]       =  T.[CHARGE単位CD19]
          ,[CHARGE単価19]         =  T.[CHARGE単価19]
          ,[CHARGECD20]           =  T.[CHARGECD20]
          ,[CHARGE通貨単位CD20]   =  T.[CHARGE通貨単位CD20]
          ,[CHARGE単位CD20]       =  T.[CHARGE単位CD20]
          ,[CHARGE単価20]         =  T.[CHARGE単価20]
          ,[TTS通貨CD]            =  T.[TTS通貨CD]
          ,[TTS単価]              =  T.[TTS単価]
          ,[BASEFREIGHT通貨CD]    =  T.[BASEFREIGHT通貨CD]
          ,[BASEFREIGHT単価]      =  T.[BASEFREIGHT単価]
          ,[GRI通貨CD]            =  T.[GRI通貨CD]
          ,[GRI単価]              =  T.[GRI単価]
          ,[FREETIME]             =  T.[FREETIME]
          ,[FREETIME備考]         =  T.[FREETIME備考]
          ,[合計概算]             =  T.[合計概算]
          ,[粗利]                 =  T.[粗利]
          ,[粗利率]               =  T.[粗利率]
          ,[サーチャージ改定日]   =  T.[サーチャージ改定日]
          ,[D_O_CHARGECD]         =  '2041'
          ,[D_O_CHARGE通貨単位CD]    =  T.[D_O_CHARGE通貨単位CD]
          ,[D_O_CHARGE単位CD]        =  T.[D_O_CHARGE単位CD]
          ,[D_O_CHARGE単価]          =  T.[D_O_CHARGE単価]
          ,[連携状態FLG]             =  T.[連携状態FLG]
--          ,[並び順_契約期間開始日]   =  T.[契約期間開始日]
--          ,[並び順_契約期間終了日]   =  T.[契約期間終了日]
--          ,[並び順_発地CD]           =  T.[発地CD]
--          ,[並び順_船社CD]           =  T.[船社CD]
--          ,[並び順_ルートCD]         =  T.[ルートCD]
--          ,[並び順_着地CD]           =  T.[着地CD]
--          ,[並び順_FREETIME]         =  T.[FREETIME]
--          ,[並び順_請求項目単位CD]   =  T.[請求項目単位CD]
/* 2025/09/17  FAK00001の場合、1とする様に修正 Totec.S.Monden-S*/
          ,[FAKフラグ]               = (SELECT CASE (SELECT 請求先CD  FROM T_仕入SB連携情報 SI_SB  WHERE SI_SB.管理NO = T.[管理NO]) WHEN 'FAK00001' THEN 1 ELSE 0 END)
/* 2025/09/17  FAK00001の場合、1とする様に修正 Totec.S.Monden-S*/
          ,[仕入請求先CD]            = (SELECT 請求先CD  FROM T_仕入SB連携情報 SI_SB  WHERE SI_SB.管理NO = T.[管理NO])
/*
          ,[CrtDatetime]             
          ,[CrtPgmID]                
          ,[CrtUserID]               
          ,[UpdDatetime]             
          ,[UpdPgmID]                
          ,[UpdUserID]               
*/


      FROM WK_見積明細情報 W
           INNER JOIN #TEMP_DETAIL_UPD_JSON T
                   ON W.仕入売価   = T.仕入売価
                  AND W.管理NO     = T.管理NO 
     WHERE W.WK_管理NO  = @in_WK_管理NO 
       AND W.使用ユーザ = @in_tanto


	 -- 一時テーブル_(#TEMP_T_見積明細情報)定義
	 -- 見積No単位に Key(見積NO,管理NO)+連携フラグ、Bay連携日時を退避
    IF OBJECT_ID(N'tempdb.. #TEMP_T_見積明細情報', N'U') IS NOT NULL
      DROP TABLE  #TEMP_T_見積明細情報;
    CREATE TABLE  #TEMP_T_見積明細情報
    ( 
        [見積NO]     NVARCHAR(14)
	  , [成約NO]     NVARCHAR(12)
	  , [成約NO行] NVARCHAR(2)
       ,[BAY連携最終更新日時] DATETIME

	);
    
    Insert into #TEMP_T_見積明細情報
--    Insert into AAA
                SELECT 見積NO
                      ,成約NO
                      ,成約NO行
                      ,BAY連携最終更新日時
                  FROM T_見積明細情報
                 WHERE 見積NO = @in_mitumori_no

	 -- 一時テーブル_明細(#TEMP_DETAIL_DEL_JSON)定義
    IF OBJECT_ID(N'tempdb.. #TEMP_DETAIL_DEL_JSON', N'U') IS NOT NULL
      DROP TABLE  #TEMP_DETAIL_DEL_JSON;
    CREATE TABLE  #TEMP_DETAIL_DEL_JSON
    ( 
        [管理NO] NVARCHAR(36)
	);
    
    -- 一時テーブルにJSONデータ展開
    INSERT INTO  #TEMP_DETAIL_DEL_JSON
    SELECT DISTINCT
        [管理NO]
	FROM
      OPENJSON(@deteil_del_jsonstring) 
    WITH
    (
        [管理NO] NVARCHAR(36)                    '$."管理NO"'
    );


/* 2024/09/13 見積条件について全件渡すように修正 nomoto-S*/

        
    -- 一時テーブル_条件_新規( #TEMP_JOKEN_ALL_JSON)定義
    IF OBJECT_ID(N'tempdb.. #TEMP_JOKEN_ALL_JSON', N'U') IS NOT NULL
      DROP TABLE  #TEMP_JOKEN_ALL_JSON;
    CREATE TABLE  #TEMP_JOKEN_ALL_JSON
    ( 
      [行NO] INT
	, [画面_行NO] INT
    , [条件内容] NVARCHAR(200)
    );
    
    -- 一時テーブルにJSONデータ展開
    INSERT INTO  #TEMP_JOKEN_ALL_JSON
    SELECT
        [行NO]
	  , [画面_行NO]
      , [条件内容]
    FROM
      OPENJSON(@jouken_all_jsonstring) 
    WITH
    (
        [行NO] INT                            '$."行NO"'
	  , [画面_行NO] INT                       '$."画面_行No"'
      , [条件内容] NVARCHAR(200)              '$."条件内容"'
    );
    
--    -- 一時テーブル_条件_更新( #TEMP_JOKEN_UPD_JSON)定義
--    IF OBJECT_ID(N'tempdb.. #TEMP_JOKEN_UPD_JSON', N'U') IS NOT NULL
--      DROP TABLE  #TEMP_JOKEN_UPD_JSON;
--    CREATE TABLE  #TEMP_JOKEN_UPD_JSON
--    ( 
--      [行NO] INT
--	, [画面_行NO] INT
--    , [条件内容] NVARCHAR(200)
--    );
--    
--    -- 一時テーブルにJSONデータ展開
--    INSERT INTO  #TEMP_JOKEN_UPD_JSON
--    SELECT
--        [行NO]
--	  , [画面_行NO]
--      , [条件内容]
--    FROM
--      OPENJSON(@jouken_upd_jsonstring) 
--    WITH
--    (
--        [行NO] INT                            '$."行NO"'
--	  , [画面_行NO] INT                       '$."画面_行No"'
--      , [条件内容] NVARCHAR(200)              '$."条件内容"'
--    );
--    
--    -- 一時テーブル_条件_削除( #TEMP_JOKEN_DEL_JSON)定義
--    IF OBJECT_ID(N'tempdb.. #TEMP_JOKEN_DEL_JSON', N'U') IS NOT NULL
--      DROP TABLE  #TEMP_JOKEN_DEL_JSON;
--    CREATE TABLE  #TEMP_JOKEN_DEL_JSON
--    ( 
--      [行NO] INT
--	, [画面_行NO] INT
--    , [条件内容] NVARCHAR(200)
--    );
--    
--    -- 一時テーブルにJSONデータ展開
--    INSERT INTO  #TEMP_JOKEN_DEL_JSON
--    SELECT
--        [行NO]
--	  , [画面_行NO]
--      , [条件内容]
--    FROM
--      OPENJSON(@jouken_del_jsonstring) 
--    WITH
--    (
--        [行NO] INT                            '$."行NO"'
--	  , [画面_行NO] INT                       '$."画面_行No"'
--      , [条件内容] NVARCHAR(200)              '$."条件内容"'
--    );



    -- カーソル値取得用変数(WK_見積明細情報)
    DECLARE @WK_管理NO NVARCHAR(36);
    DECLARE @使用ユーザ NVARCHAR(500);
    DECLARE @仕入売価 NVARCHAR(5);
    DECLARE @管理NO NVARCHAR(36);
    DECLARE @担当者CD NVARCHAR(30);
    DECLARE @処理区分 NVARCHAR(1);
    DECLARE @成約NO NVARCHAR(12);
    DECLARE @成約NO枝番 NVARCHAR(4);
    DECLARE @成約NO行番 NVARCHAR(2);
    DECLARE @貨物区分 NVARCHAR(1);
    DECLARE @契約顧客区分 NVARCHAR(1);
    DECLARE @請求先CD NVARCHAR(9);
    DECLARE @成約先状況1 NVARCHAR(50);
    DECLARE @成約先状況2 NVARCHAR(50);
    DECLARE @成約先状況3 NVARCHAR(50);
    DECLARE @成約先状況4 NVARCHAR(50);
    DECLARE @成約先状況5 NVARCHAR(50);
    DECLARE @成約先状況6 NVARCHAR(50);
    DECLARE @作業形態CD NVARCHAR(4);
    DECLARE @荷主CD NVARCHAR(10);
    DECLARE @契約期間開始日 DATE;
    DECLARE @契約期間終了日 DATE;
    DECLARE @発地CD NVARCHAR(5);
    DECLARE @船社CD NVARCHAR(3);
    DECLARE @ルートCD NVARCHAR(5);
    DECLARE @着地CD NVARCHAR(5);
    DECLARE @請求項目CD NVARCHAR(4);
    DECLARE @請求項目通貨CD NVARCHAR(4);
    DECLARE @請求項目単位CD NVARCHAR(4);
    DECLARE @請求項目単価 DECIMAL(12, 0);
    DECLARE @備考 NVARCHAR(100);
    DECLARE @運送形態CD NVARCHAR(4);
    DECLARE @発地2CD NVARCHAR(5);
    DECLARE @発地2住所 NVARCHAR(100);
    DECLARE @着地2CD NVARCHAR(5);
    DECLARE @着地2住所 NVARCHAR(100);
    DECLARE @CHARGECD1 NVARCHAR(4);
    DECLARE @CHARGE通貨単位CD1 NVARCHAR(4);
    DECLARE @CHARGE単位CD1 NVARCHAR(4);
    DECLARE @CHARGE単価1 DECIMAL(12, 0);
    DECLARE @CHARGECD2 NVARCHAR(4);
    DECLARE @CHARGE通貨単位CD2 NVARCHAR(4);
    DECLARE @CHARGE単位CD2 NVARCHAR(4);
    DECLARE @CHARGE単価2 DECIMAL(12, 0);
    DECLARE @CHARGECD3 NVARCHAR(4);
    DECLARE @CHARGE通貨単位CD3 NVARCHAR(4);
    DECLARE @CHARGE単位CD3 NVARCHAR(4);
    DECLARE @CHARGE単価3 DECIMAL(12, 0);
    DECLARE @CHARGECD4 NVARCHAR(4);
    DECLARE @CHARGE通貨単位CD4 NVARCHAR(4);
    DECLARE @CHARGE単位CD4 NVARCHAR(4);
    DECLARE @CHARGE単価4 DECIMAL(12, 0);
    DECLARE @CHARGECD5 NVARCHAR(4);
    DECLARE @CHARGE通貨単位CD5 NVARCHAR(4);
    DECLARE @CHARGE単位CD5 NVARCHAR(4);
    DECLARE @CHARGE単価5 DECIMAL(12, 0);
    DECLARE @CHARGECD6 NVARCHAR(4);
    DECLARE @CHARGE通貨単位CD6 NVARCHAR(4);
    DECLARE @CHARGE単位CD6 NVARCHAR(4);
    DECLARE @CHARGE単価6 DECIMAL(12, 0);
    DECLARE @CHARGECD7 NVARCHAR(4);
    DECLARE @CHARGE通貨単位CD7 NVARCHAR(4);
    DECLARE @CHARGE単位CD7 NVARCHAR(4);
    DECLARE @CHARGE単価7 DECIMAL(12, 0);
    DECLARE @CHARGECD8 NVARCHAR(4);
    DECLARE @CHARGE通貨単位CD8 NVARCHAR(4);
    DECLARE @CHARGE単位CD8 NVARCHAR(4);
    DECLARE @CHARGE単価8 DECIMAL(12, 0);
    DECLARE @CHARGECD9 NVARCHAR(4);
    DECLARE @CHARGE通貨単位CD9 NVARCHAR(4);
    DECLARE @CHARGE単位CD9 NVARCHAR(4);
    DECLARE @CHARGE単価9 DECIMAL(12, 0);
    DECLARE @CHARGECD10 NVARCHAR(4);
    DECLARE @CHARGE通貨単位CD10 NVARCHAR(4);
    DECLARE @CHARGE単位CD10 NVARCHAR(4);
    DECLARE @CHARGE単価10 DECIMAL(12, 0);
    DECLARE @CHARGECD11 NVARCHAR(4);
    DECLARE @CHARGE通貨単位CD11 NVARCHAR(4);
    DECLARE @CHARGE単位CD11 NVARCHAR(4);
    DECLARE @CHARGE単価11 DECIMAL(12, 0);
    DECLARE @CHARGECD12 NVARCHAR(4);
    DECLARE @CHARGE通貨単位CD12 NVARCHAR(4);
    DECLARE @CHARGE単位CD12 NVARCHAR(4);
    DECLARE @CHARGE単価12 DECIMAL(12, 0);
    DECLARE @CHARGECD13 NVARCHAR(4);
    DECLARE @CHARGE通貨単位CD13 NVARCHAR(4);
    DECLARE @CHARGE単位CD13 NVARCHAR(4);
    DECLARE @CHARGE単価13 DECIMAL(12, 0);
    DECLARE @CHARGECD14 NVARCHAR(4);
    DECLARE @CHARGE通貨単位CD14 NVARCHAR(4);
    DECLARE @CHARGE単位CD14 NVARCHAR(4);
    DECLARE @CHARGE単価14 DECIMAL(12, 0);
    DECLARE @CHARGECD15 NVARCHAR(4);
    DECLARE @CHARGE通貨単位CD15 NVARCHAR(4);
    DECLARE @CHARGE単位CD15 NVARCHAR(4);
    DECLARE @CHARGE単価15 DECIMAL(12, 0);
    DECLARE @CHARGECD16 NVARCHAR(4);
    DECLARE @CHARGE通貨単位CD16 NVARCHAR(4);
    DECLARE @CHARGE単位CD16 NVARCHAR(4);
    DECLARE @CHARGE単価16 DECIMAL(12, 0);
    DECLARE @CHARGECD17 NVARCHAR(4);
    DECLARE @CHARGE通貨単位CD17 NVARCHAR(4);
    DECLARE @CHARGE単位CD17 NVARCHAR(4);
    DECLARE @CHARGE単価17 DECIMAL(12, 0);
    DECLARE @CHARGECD18 NVARCHAR(4);
    DECLARE @CHARGE通貨単位CD18 NVARCHAR(4);
    DECLARE @CHARGE単位CD18 NVARCHAR(4);
    DECLARE @CHARGE単価18 DECIMAL(12, 0);
    DECLARE @CHARGECD19 NVARCHAR(4);
    DECLARE @CHARGE通貨単位CD19 NVARCHAR(4);
    DECLARE @CHARGE単位CD19 NVARCHAR(4);
    DECLARE @CHARGE単価19 DECIMAL(12, 0);
    DECLARE @CHARGECD20 NVARCHAR(4);
    DECLARE @CHARGE通貨単位CD20 NVARCHAR(4);
    DECLARE @CHARGE単位CD20 NVARCHAR(4);
    DECLARE @CHARGE単価20 DECIMAL(12, 0);
    DECLARE @TTS通貨CD NVARCHAR(4);
    DECLARE @TTS単価 DECIMAL(12, 0);
    DECLARE @BASEFREIGHT通貨CD NVARCHAR(4);
    DECLARE @BASEFREIGHT単価 DECIMAL(12, 0);
    DECLARE @GRI通貨CD NVARCHAR(4);
    DECLARE @GRI単価 DECIMAL(12, 0);
    DECLARE @FREETIME NVARCHAR(10);
    DECLARE @FREETIME備考 NVARCHAR(100);
    DECLARE @合計概算 DECIMAL(12, 0);
    DECLARE @粗利 DECIMAL(12, 0);
    DECLARE @粗利率 DECIMAL(5, 2);
    DECLARE @サーチャージ改定日 DATE;
    DECLARE @D_O_CHARGECD NVARCHAR(4);
    DECLARE @D_O_CHARGE通貨単位CD NVARCHAR(4);
    DECLARE @D_O_CHARGE単位CD NVARCHAR(4);
    DECLARE @D_O_CHARGE単価 DECIMAL(12, 0);
    DECLARE @連携状態FLG NVARCHAR(1);
    DECLARE @並び順_契約期間開始日 DATE;
    DECLARE @並び順_契約期間終了日 DATE;
    DECLARE @並び順_発地CD NVARCHAR(5);
    DECLARE @並び順_船社CD NVARCHAR(3);
    DECLARE @並び順_ルートCD NVARCHAR(5);
    DECLARE @並び順_着地CD NVARCHAR(5);
    DECLARE @並び順_FREETIME NVARCHAR(10);
    DECLARE @並び順_請求項目単位CD NVARCHAR(4);
    DECLARE @FAKフラグ NVARCHAR(1);
    DECLARE @仕入請求先CD NVARCHAR(9);
/*
    DECLARE @CrtDatetime DATETIME;
    DECLARE @CrtPgmID VARCHAR(128);
    DECLARE @CrtUserID VARCHAR(128);
    DECLARE @UpdDatetime DATETIME;
    DECLARE @UpdPgmID VARCHAR(128);
    DECLARE @UpdUserID VARCHAR(128);
*/



	DECLARE @no INT;
    DECLARE @更新件数 int;

    -- サーチャージ判定フラグ
    DECLARE @SURCHARGE01FLG INT;
    DECLARE @SURCHARGE02FLG INT;
    DECLARE @SURCHARGE03FLG INT;
    DECLARE @SURCHARGE04FLG INT;
    DECLARE @SURCHARGE05FLG INT;
    DECLARE @SURCHARGE06FLG INT;
    DECLARE @SURCHARGE07FLG INT;
    DECLARE @SURCHARGE08FLG INT;
    DECLARE @SURCHARGE09FLG INT;
    DECLARE @SURCHARGE10FLG INT;
    DECLARE @SURCHARGE11FLG INT;
    DECLARE @SURCHARGE12FLG INT;
    DECLARE @SURCHARGE13FLG INT;
    DECLARE @SURCHARGE14FLG INT;
    DECLARE @SURCHARGE15FLG INT;
    DECLARE @SURCHARGE16FLG INT;
    DECLARE @SURCHARGE17FLG INT;
    DECLARE @SURCHARGE18FLG INT;
    DECLARE @SURCHARGE19FLG INT;
    DECLARE @SURCHARGE20FLG INT;
    
    
    -- サーチャージ前詰め対象フラグ
    SELECT  
            @SURCHARGE01FLG = CASE WHEN COUNT(CASE WHEN CHARGECD1  <> '' AND CHARGECD1  IS NOT NULL THEN 1 ELSE NULL END) > 0 THEN 1 ELSE 0 END
           ,@SURCHARGE02FLG = CASE WHEN COUNT(CASE WHEN CHARGECD2  <> '' AND CHARGECD2  IS NOT NULL THEN 1 ELSE NULL END) > 0 THEN 1 ELSE 0 END
           ,@SURCHARGE03FLG = CASE WHEN COUNT(CASE WHEN CHARGECD3  <> '' AND CHARGECD3  IS NOT NULL THEN 1 ELSE NULL END) > 0 THEN 1 ELSE 0 END
           ,@SURCHARGE04FLG = CASE WHEN COUNT(CASE WHEN CHARGECD4  <> '' AND CHARGECD4  IS NOT NULL THEN 1 ELSE NULL END) > 0 THEN 1 ELSE 0 END
           ,@SURCHARGE05FLG = CASE WHEN COUNT(CASE WHEN CHARGECD5  <> '' AND CHARGECD5  IS NOT NULL THEN 1 ELSE NULL END) > 0 THEN 1 ELSE 0 END
           ,@SURCHARGE06FLG = CASE WHEN COUNT(CASE WHEN CHARGECD6  <> '' AND CHARGECD6  IS NOT NULL THEN 1 ELSE NULL END) > 0 THEN 1 ELSE 0 END
           ,@SURCHARGE07FLG = CASE WHEN COUNT(CASE WHEN CHARGECD7  <> '' AND CHARGECD7  IS NOT NULL THEN 1 ELSE NULL END) > 0 THEN 1 ELSE 0 END
           ,@SURCHARGE08FLG = CASE WHEN COUNT(CASE WHEN CHARGECD8  <> '' AND CHARGECD8  IS NOT NULL THEN 1 ELSE NULL END) > 0 THEN 1 ELSE 0 END
           ,@SURCHARGE09FLG = CASE WHEN COUNT(CASE WHEN CHARGECD9  <> '' AND CHARGECD9  IS NOT NULL THEN 1 ELSE NULL END) > 0 THEN 1 ELSE 0 END
           ,@SURCHARGE10FLG = CASE WHEN COUNT(CASE WHEN CHARGECD10 <> '' AND CHARGECD10 IS NOT NULL THEN 1 ELSE NULL END) > 0 THEN 1 ELSE 0 END
           ,@SURCHARGE11FLG = CASE WHEN COUNT(CASE WHEN CHARGECD11 <> '' AND CHARGECD11 IS NOT NULL THEN 1 ELSE NULL END) > 0 THEN 1 ELSE 0 END
           ,@SURCHARGE12FLG = CASE WHEN COUNT(CASE WHEN CHARGECD12 <> '' AND CHARGECD12 IS NOT NULL THEN 1 ELSE NULL END) > 0 THEN 1 ELSE 0 END
           ,@SURCHARGE13FLG = CASE WHEN COUNT(CASE WHEN CHARGECD13 <> '' AND CHARGECD13 IS NOT NULL THEN 1 ELSE NULL END) > 0 THEN 1 ELSE 0 END
           ,@SURCHARGE14FLG = CASE WHEN COUNT(CASE WHEN CHARGECD14 <> '' AND CHARGECD14 IS NOT NULL THEN 1 ELSE NULL END) > 0 THEN 1 ELSE 0 END
           ,@SURCHARGE15FLG = CASE WHEN COUNT(CASE WHEN CHARGECD15 <> '' AND CHARGECD15 IS NOT NULL THEN 1 ELSE NULL END) > 0 THEN 1 ELSE 0 END
           ,@SURCHARGE16FLG = CASE WHEN COUNT(CASE WHEN CHARGECD16 <> '' AND CHARGECD16 IS NOT NULL THEN 1 ELSE NULL END) > 0 THEN 1 ELSE 0 END
           ,@SURCHARGE17FLG = CASE WHEN COUNT(CASE WHEN CHARGECD17 <> '' AND CHARGECD17 IS NOT NULL THEN 1 ELSE NULL END) > 0 THEN 1 ELSE 0 END
           ,@SURCHARGE18FLG = CASE WHEN COUNT(CASE WHEN CHARGECD18 <> '' AND CHARGECD18 IS NOT NULL THEN 1 ELSE NULL END) > 0 THEN 1 ELSE 0 END
           ,@SURCHARGE19FLG = CASE WHEN COUNT(CASE WHEN CHARGECD19 <> '' AND CHARGECD19 IS NOT NULL THEN 1 ELSE NULL END) > 0 THEN 1 ELSE 0 END
           ,@SURCHARGE20FLG = CASE WHEN COUNT(CASE WHEN CHARGECD20 <> '' AND CHARGECD20 IS NOT NULL THEN 1 ELSE NULL END) > 0 THEN 1 ELSE 0 END
     FROM WK_見積明細情報
    WHERE WK_管理NO = @in_WK_管理NO
      AND 仕入売価 = '売価タリフ'


    --** 明細情報の更新 **--
	-- 一時テーブル_売価(#TEMP_MITUMORI_DETAIL)定義
	IF OBJECT_ID(N'tempdb..#TEMP_MITUMORI_DETAIL', N'U') IS NOT NULL
      DROP TABLE #TEMP_MITUMORI_DETAIL;
    CREATE TABLE #TEMP_MITUMORI_DETAIL(
      No INT  
    , SurchargeCD NVARCHAR(4)
    , SurchargeTuukaTaniCD NVARCHAR(4)
    , SurchargeGenkaTaniCD NVARCHAR(4)
    , SurchargeTanka DECIMAL(12, 0)
    );
	-- カーソル宣言 
    DECLARE cur CURSOR
      LOCAL FAST_FORWARD 
    FOR
      SELECT  WK_管理NO
             ,使用ユーザ
             ,仕入売価
             ,管理NO
             ,担当者CD
             ,処理区分
             ,成約NO
             ,成約NO枝番
             ,成約NO行番
             ,貨物区分
             ,契約顧客区分
             ,請求先CD
             ,成約先状況1
             ,成約先状況2
             ,成約先状況3
             ,成約先状況4
             ,成約先状況5
             ,成約先状況6
             ,作業形態CD
             ,荷主CD
             ,契約期間開始日
             ,契約期間終了日
             ,発地CD
             ,船社CD
             ,ルートCD
             ,着地CD
             ,請求項目CD
             ,請求項目通貨CD
             ,請求項目単位CD
             ,請求項目単価
             ,備考
             ,運送形態CD
             ,発地2CD
             ,発地2住所
             ,着地2CD
             ,着地2住所
             ,CHARGECD1
             ,CHARGE通貨単位CD1
             ,CHARGE単位CD1
             ,CHARGE単価1
             ,CHARGECD2
             ,CHARGE通貨単位CD2
             ,CHARGE単位CD2
             ,CHARGE単価2
             ,CHARGECD3
             ,CHARGE通貨単位CD3
             ,CHARGE単位CD3
             ,CHARGE単価3
             ,CHARGECD4
             ,CHARGE通貨単位CD4
             ,CHARGE単位CD4
             ,CHARGE単価4
             ,CHARGECD5
             ,CHARGE通貨単位CD5
             ,CHARGE単位CD5
             ,CHARGE単価5
             ,CHARGECD6
             ,CHARGE通貨単位CD6
             ,CHARGE単位CD6
             ,CHARGE単価6
             ,CHARGECD7
             ,CHARGE通貨単位CD7
             ,CHARGE単位CD7
             ,CHARGE単価7
             ,CHARGECD8
             ,CHARGE通貨単位CD8
             ,CHARGE単位CD8
             ,CHARGE単価8
             ,CHARGECD9
             ,CHARGE通貨単位CD9
             ,CHARGE単位CD9
             ,CHARGE単価9
             ,CHARGECD10
             ,CHARGE通貨単位CD10
             ,CHARGE単位CD10
             ,CHARGE単価10
             ,CHARGECD11
             ,CHARGE通貨単位CD11
             ,CHARGE単位CD11
             ,CHARGE単価11
             ,CHARGECD12
             ,CHARGE通貨単位CD12
             ,CHARGE単位CD12
             ,CHARGE単価12
             ,CHARGECD13
             ,CHARGE通貨単位CD13
             ,CHARGE単位CD13
             ,CHARGE単価13
             ,CHARGECD14
             ,CHARGE通貨単位CD14
             ,CHARGE単位CD14
             ,CHARGE単価14
             ,CHARGECD15
             ,CHARGE通貨単位CD15
             ,CHARGE単位CD15
             ,CHARGE単価15
             ,CHARGECD16
             ,CHARGE通貨単位CD16
             ,CHARGE単位CD16
             ,CHARGE単価16
             ,CHARGECD17
             ,CHARGE通貨単位CD17
             ,CHARGE単位CD17
             ,CHARGE単価17
             ,CHARGECD18
             ,CHARGE通貨単位CD18
             ,CHARGE単位CD18
             ,CHARGE単価18
             ,CHARGECD19
             ,CHARGE通貨単位CD19
             ,CHARGE単位CD19
             ,CHARGE単価19
             ,CHARGECD20
             ,CHARGE通貨単位CD20
             ,CHARGE単位CD20
             ,CHARGE単価20
             ,TTS通貨CD
             ,TTS単価
             ,BASEFREIGHT通貨CD
             ,BASEFREIGHT単価
             ,GRI通貨CD
             ,GRI単価
             ,FREETIME
             ,FREETIME備考
             ,合計概算
             ,粗利
             ,粗利率
             ,サーチャージ改定日 
             ,D_O_CHARGECD
             ,D_O_CHARGE通貨単位CD
             ,D_O_CHARGE単位CD
             ,D_O_CHARGE単価
             ,連携状態FLG
             ,並び順_契約期間開始日
             ,並び順_契約期間終了日
             ,並び順_発地CD
             ,並び順_船社CD
             ,並び順_ルートCD
             ,並び順_着地CD
             ,並び順_FREETIME
             ,並び順_請求項目単位CD
             ,FAKフラグ
             ,仕入請求先CD
/*
             ,CrtDatetime
             ,CrtPgmID
             ,CrtUserID
             ,UpdDatetime
             ,UpdPgmID
             ,UpdUserID
*/
       FROM WK_見積明細情報
      WHERE WK_管理NO = @in_WK_管理NO
        AND 仕入売価 = '売価タリフ'


     -- T_見積明細情報削除処理
      DELETE FROM T_見積明細情報 
             WHERE 見積NO=@in_mitumori_no

      -- カーソルオープン
    OPEN cur;
    -- 先頭レコード読み込み
    FETCH NEXT FROM cur
      INTO
          @WK_管理NO
         ,@使用ユーザ
         ,@仕入売価
         ,@管理NO
         ,@担当者CD
         ,@処理区分
         ,@成約NO
         ,@成約NO枝番
         ,@成約NO行番
         ,@貨物区分
         ,@契約顧客区分
         ,@請求先CD
         ,@成約先状況1
         ,@成約先状況2
         ,@成約先状況3
         ,@成約先状況4
         ,@成約先状況5
         ,@成約先状況6
         ,@作業形態CD
         ,@荷主CD
         ,@契約期間開始日
         ,@契約期間終了日
         ,@発地CD
         ,@船社CD
         ,@ルートCD
         ,@着地CD
         ,@請求項目CD
         ,@請求項目通貨CD
         ,@請求項目単位CD
         ,@請求項目単価
         ,@備考
         ,@運送形態CD
         ,@発地2CD
         ,@発地2住所
         ,@着地2CD
         ,@着地2住所
         ,@CHARGECD1
         ,@CHARGE通貨単位CD1
         ,@CHARGE単位CD1
         ,@CHARGE単価1
         ,@CHARGECD2
         ,@CHARGE通貨単位CD2
         ,@CHARGE単位CD2
         ,@CHARGE単価2
         ,@CHARGECD3
         ,@CHARGE通貨単位CD3
         ,@CHARGE単位CD3
         ,@CHARGE単価3
         ,@CHARGECD4
         ,@CHARGE通貨単位CD4
         ,@CHARGE単位CD4
         ,@CHARGE単価4
         ,@CHARGECD5
         ,@CHARGE通貨単位CD5
         ,@CHARGE単位CD5
         ,@CHARGE単価5
         ,@CHARGECD6
         ,@CHARGE通貨単位CD6
         ,@CHARGE単位CD6
         ,@CHARGE単価6
         ,@CHARGECD7
         ,@CHARGE通貨単位CD7
         ,@CHARGE単位CD7
         ,@CHARGE単価7
         ,@CHARGECD8
         ,@CHARGE通貨単位CD8
         ,@CHARGE単位CD8
         ,@CHARGE単価8
         ,@CHARGECD9
         ,@CHARGE通貨単位CD9
         ,@CHARGE単位CD9
         ,@CHARGE単価9
         ,@CHARGECD10
         ,@CHARGE通貨単位CD10
         ,@CHARGE単位CD10
         ,@CHARGE単価10
         ,@CHARGECD11
         ,@CHARGE通貨単位CD11
         ,@CHARGE単位CD11
         ,@CHARGE単価11
         ,@CHARGECD12
         ,@CHARGE通貨単位CD12
         ,@CHARGE単位CD12
         ,@CHARGE単価12
         ,@CHARGECD13
         ,@CHARGE通貨単位CD13
         ,@CHARGE単位CD13
         ,@CHARGE単価13
         ,@CHARGECD14
         ,@CHARGE通貨単位CD14
         ,@CHARGE単位CD14
         ,@CHARGE単価14
         ,@CHARGECD15
         ,@CHARGE通貨単位CD15
         ,@CHARGE単位CD15
         ,@CHARGE単価15
         ,@CHARGECD16
         ,@CHARGE通貨単位CD16
         ,@CHARGE単位CD16
         ,@CHARGE単価16
         ,@CHARGECD17
         ,@CHARGE通貨単位CD17
         ,@CHARGE単位CD17
         ,@CHARGE単価17
         ,@CHARGECD18
         ,@CHARGE通貨単位CD18
         ,@CHARGE単位CD18
         ,@CHARGE単価18
         ,@CHARGECD19
         ,@CHARGE通貨単位CD19
         ,@CHARGE単位CD19
         ,@CHARGE単価19
         ,@CHARGECD20
         ,@CHARGE通貨単位CD20
         ,@CHARGE単位CD20
         ,@CHARGE単価20
         ,@TTS通貨CD
         ,@TTS単価
         ,@BASEFREIGHT通貨CD
         ,@BASEFREIGHT単価
         ,@GRI通貨CD
         ,@GRI単価
         ,@FREETIME
         ,@FREETIME備考
         ,@合計概算
         ,@粗利
         ,@粗利率
         ,@サーチャージ改定日 
         ,@D_O_CHARGECD
         ,@D_O_CHARGE通貨単位CD
         ,@D_O_CHARGE単位CD
         ,@D_O_CHARGE単価
         ,@連携状態FLG
         ,@並び順_契約期間開始日
         ,@並び順_契約期間終了日
         ,@並び順_発地CD
         ,@並び順_船社CD
         ,@並び順_ルートCD
         ,@並び順_着地CD
         ,@並び順_FREETIME
         ,@並び順_請求項目単位CD
         ,@FAKフラグ
         ,@仕入請求先CD;
    
	WHILE @@FETCH_STATUS = 0
    BEGIN
	  -- 初期化
      SET @no = 0;
	  DELETE FROM #TEMP_MITUMORI_DETAIL;
	  -- 前詰め処理の為FLGが1のデータを登録していく
      IF @SURCHARGE01FLG = 1 
      BEGIN
        SET @no += 1;
        INSERT INTO #TEMP_MITUMORI_DETAIL
        VALUES
        (@no, @CHARGECD1, @CHARGE通貨単位CD1, @CHARGE単位CD1, @CHARGE単価1);
      END;
      
      IF @SURCHARGE02FLG = 1
      BEGIN
        SET @no += 1;
        INSERT INTO #TEMP_MITUMORI_DETAIL
        VALUES
        (@no, @CHARGECD2,  @CHARGE通貨単位CD2, @CHARGE単位CD2, @CHARGE単価2);
      END;
      
      IF @SURCHARGE03FLG = 1
      BEGIN
        SET @no += 1;
        INSERT INTO #TEMP_MITUMORI_DETAIL
        VALUES
        (@no, @CHARGECD3,  @CHARGE通貨単位CD3, @CHARGE単位CD3, @CHARGE単価3);
      END;
      
      IF @SURCHARGE04FLG = 1
      BEGIN
        SET @no += 1;
        INSERT INTO #TEMP_MITUMORI_DETAIL
        VALUES
        (@no, @CHARGECD4,  @CHARGE通貨単位CD4, @CHARGE単位CD4, @CHARGE単価4);
      END;
      
      IF @SURCHARGE05FLG = 1
      BEGIN
        SET @no += 1;
        INSERT INTO #TEMP_MITUMORI_DETAIL
        VALUES
        (@no, @CHARGECD5,  @CHARGE通貨単位CD5, @CHARGE単位CD5, @CHARGE単価5);
      END;
      
      IF @SURCHARGE06FLG = 1
      BEGIN
        SET @no += 1;
        INSERT INTO #TEMP_MITUMORI_DETAIL
        VALUES
        (@no, @CHARGECD6,  @CHARGE通貨単位CD6,  @CHARGE単位CD6,@CHARGE単価6);
      END;
      
      IF @SURCHARGE07FLG = 1
      BEGIN
        SET @no += 1;
        INSERT INTO #TEMP_MITUMORI_DETAIL
        VALUES
        (@no, @CHARGECD7,  @CHARGE通貨単位CD7, @CHARGE単位CD7, @CHARGE単価7);
      END;
      
      IF @SURCHARGE08FLG = 1
      BEGIN
        SET @no += 1;
        INSERT INTO #TEMP_MITUMORI_DETAIL
        VALUES
        (@no, @CHARGECD8,  @CHARGE通貨単位CD8, @CHARGE単位CD8, @CHARGE単価8);
      END;
      
      IF @SURCHARGE09FLG = 1
      BEGIN
        SET @no += 1;
        INSERT INTO #TEMP_MITUMORI_DETAIL
        VALUES
        (@no, @CHARGECD9,  @CHARGE通貨単位CD9, @CHARGE単位CD9, @CHARGE単価9);
      END;
      
      IF @SURCHARGE10FLG = 1
      BEGIN
        SET @no += 1;
        INSERT INTO #TEMP_MITUMORI_DETAIL
        VALUES
        (@no, @CHARGECD10,  @CHARGE通貨単位CD10, @CHARGE単位CD10, @CHARGE単価10);
      END;
      
      IF @SURCHARGE11FLG = 1
      BEGIN
        SET @no += 1;
        INSERT INTO #TEMP_MITUMORI_DETAIL
        VALUES
        (@no, @CHARGECD11, @CHARGE通貨単位CD11, @CHARGE単位CD11, @CHARGE単価11);
      END;
      
      IF @SURCHARGE12FLG = 1
      BEGIN
        SET @no += 1;
        INSERT INTO #TEMP_MITUMORI_DETAIL
        VALUES
        (@no, @CHARGECD12,  @CHARGE通貨単位CD12, @CHARGE単位CD12, @CHARGE単価12);
      END;
      
      IF @SURCHARGE13FLG = 1
      BEGIN
        SET @no += 1;
        INSERT INTO #TEMP_MITUMORI_DETAIL
        VALUES
        (@no, @CHARGECD13,  @CHARGE通貨単位CD13, @CHARGE単位CD13, @CHARGE単価13);
      END;
      
      IF @SURCHARGE14FLG = 1
      BEGIN
        SET @no += 1;
        INSERT INTO #TEMP_MITUMORI_DETAIL
        VALUES
        (@no, @CHARGECD14,  @CHARGE通貨単位CD14, @CHARGE単位CD14, @CHARGE単価14);
      END;
      
      IF @SURCHARGE15FLG = 1
      BEGIN
        SET @no += 1;
        INSERT INTO #TEMP_MITUMORI_DETAIL
        VALUES
        (@no, @CHARGECD15,  @CHARGE通貨単位CD15, @CHARGE単位CD15, @CHARGE単価15);
      END;
      
      IF @SURCHARGE16FLG = 1
      BEGIN
        SET @no += 1;
        INSERT INTO #TEMP_MITUMORI_DETAIL
        VALUES
        (@no, @CHARGECD16,  @CHARGE通貨単位CD16, @CHARGE単位CD16, @CHARGE単価16);
      END;
      
      IF @SURCHARGE17FLG = 1
      BEGIN
        SET @no += 1;
        INSERT INTO #TEMP_MITUMORI_DETAIL
        VALUES
        (@no, @CHARGECD17,  @CHARGE通貨単位CD17, @CHARGE単位CD17, @CHARGE単価17);
      END;
      
      IF @SURCHARGE18FLG = 1
      BEGIN
        SET @no += 1;
        INSERT INTO #TEMP_MITUMORI_DETAIL
        VALUES
        (@no, @CHARGECD18,  @CHARGE通貨単位CD18, @CHARGE単位CD18, @CHARGE単価18);
      END;
      
      IF @SURCHARGE19FLG = 1
      BEGIN
        SET @no += 1;
        INSERT INTO #TEMP_MITUMORI_DETAIL
        VALUES
        (@no, @CHARGECD19,  @CHARGE通貨単位CD19, @CHARGE単位CD19, @CHARGE単価19);
      END;
      
      IF @SURCHARGE20FLG = 1
      BEGIN
        SET @no += 1;
        INSERT INTO #TEMP_MITUMORI_DETAIL
        VALUES
        (@no, @CHARGECD20,  @CHARGE通貨単位CD20, @CHARGE単位CD20, @CHARGE単価20);
      END;

	  WHILE @no < 20
      BEGIN
        SET @no += 1;
        INSERT INTO #TEMP_MITUMORI_DETAIL
        VALUES
        (@no, NULL, NULL, NULL, NULL);
      END;

     -- 排他処理ここがいいかも

           --追加処理
           INSERT T_見積明細情報 
                     (
                       [見積NO]
                      ,[管理NO]
                      ,[担当者CD]
                      ,[処理区分]
                      ,[成約NO]
                      ,[成約NO枝番]
                      ,[成約NO行]
                      ,[貨物区分]
                      ,[契約顧客区分]
                      ,[請求先CD]
                      ,[成約先状況1]
                      ,[成約先状況2]
                      ,[成約先状況3]
                      ,[成約先状況4]
                      ,[成約先状況5]
                      ,[成約先状況6]
                      ,[作業形態CD]
                      ,[荷主CD]
                      ,[契約期間開始日]
                      ,[契約期間終了日]
                      ,[発地CD]
                      ,[船社CD]
                      ,[ルートCD]
                      ,[着地CD]
                      ,[請求項目CD]
                      ,[請求項目通貨CD]
                      ,[請求項目単位CD]
                      ,[請求項目単価]
                      ,[備考]
                      ,[運送形態CD]
                      ,[発地2CD]
                      ,[発地2住所]
                      ,[着地2CD]
                      ,[着地2住所]
                      ,[CHARGECD1]
                      ,[CHARGE通貨単位CD1]
                      ,[CHARGE単位CD1]
                      ,[CHARGE単価1]
                      ,[CHARGECD2]
                      ,[CHARGE通貨単位CD2]
                      ,[CHARGE単位CD2]
                      ,[CHARGE単価2]
                      ,[CHARGECD3]
                      ,[CHARGE通貨単位CD3]
                      ,[CHARGE単位CD3]
                      ,[CHARGE単価3]
                      ,[CHARGECD4]
                      ,[CHARGE通貨単位CD4]
                      ,[CHARGE単位CD4]
                      ,[CHARGE単価4]
                      ,[CHARGECD5]
                      ,[CHARGE通貨単位CD5]
                      ,[CHARGE単位CD5]
                      ,[CHARGE単価5]
                      ,[CHARGECD6]
                      ,[CHARGE通貨単位CD6]
                      ,[CHARGE単位CD6]
                      ,[CHARGE単価6]
                      ,[CHARGECD7]
                      ,[CHARGE通貨単位CD7]
                      ,[CHARGE単位CD7]
                      ,[CHARGE単価7]
                      ,[CHARGECD8]
                      ,[CHARGE通貨単位CD8]
                      ,[CHARGE単位CD8]
                      ,[CHARGE単価8]
                      ,[CHARGECD9]
                      ,[CHARGE通貨単位CD9]
                      ,[CHARGE単位CD9]
                      ,[CHARGE単価9]
                      ,[CHARGECD10]
                      ,[CHARGE通貨単位CD10]
                      ,[CHARGE単位CD10]
                      ,[CHARGE単価10]
                      ,[CHARGECD11]
                      ,[CHARGE通貨単位CD11]
                      ,[CHARGE単位CD11]
                      ,[CHARGE単価11]
                      ,[CHARGECD12]
                      ,[CHARGE通貨単位CD12]
                      ,[CHARGE単位CD12]
                      ,[CHARGE単価12]
                      ,[CHARGECD13]
                      ,[CHARGE通貨単位CD13]
                      ,[CHARGE単位CD13]
                      ,[CHARGE単価13]
                      ,[CHARGECD14]
                      ,[CHARGE通貨単位CD14]
                      ,[CHARGE単位CD14]
                      ,[CHARGE単価14]
                      ,[CHARGECD15]
                      ,[CHARGE通貨単位CD15]
                      ,[CHARGE単位CD15]
                      ,[CHARGE単価15]
                      ,[CHARGECD16]
                      ,[CHARGE通貨単位CD16]
                      ,[CHARGE単位CD16]
                      ,[CHARGE単価16]
                      ,[CHARGECD17]
                      ,[CHARGE通貨単位CD17]
                      ,[CHARGE単位CD17]
                      ,[CHARGE単価17]
                      ,[CHARGECD18]
                      ,[CHARGE通貨単位CD18]
                      ,[CHARGE単位CD18]
                      ,[CHARGE単価18]
                      ,[CHARGECD19]
                      ,[CHARGE通貨単位CD19]
                      ,[CHARGE単位CD19]
                      ,[CHARGE単価19]
                      ,[CHARGECD20]
                      ,[CHARGE通貨単位CD20]
                      ,[CHARGE単位CD20]
                      ,[CHARGE単価20]
                      ,[TTS通貨CD]
                      ,[TTS単価]
                      ,[BASEFREIGHT通貨CD]
                      ,[BASEFREIGHT単価]
                      ,[GRI通貨CD]
                      ,[GRI単価]
                      ,[FREETIME]
                      ,[FREETIME備考]
                      ,[合計概算]
                      ,[粗利]
                      ,[粗利率]
                      ,[サーチャージ改定日]
                      ,[D_O_CHARGECD]
                      ,[D_O_CHARGE通貨単位CD]
                      ,[D_O_CHARGE単位CD]
                      ,[D_O_CHARGE単価]
                      ,[連携状態FLG]
                      ,[FGC_CreateDate]
                      ,[FGC_LastModifier]
                      ,[FGC_LastModifyDate]
                      ,[FGC_Creator]
                      ,[FGC_UpdateHelp]
                      ,[FGC_Rowversion]
                     )
                SELECT
                       @in_mitumori_no
                      ,@管理NO
                      ,@担当者CD
                      ,@処理区分
                      ,@成約NO
                      ,@成約NO枝番
                      ,@成約NO行番
                      ,@貨物区分
                      ,@契約顧客区分
                      ,@請求先CD
                      ,@成約先状況1
                      ,@成約先状況2
                      ,@成約先状況3
                      ,@成約先状況4
/* 2024/09/18 追加時は成約先状況5に見積番号をセット H.Kuriyama-S */
                      --,@成約先状況5
                      ,@in_mitumori_no AS 成約先状況5
/* 2024/09/18 追加時は成約先状況5に見積番号をセット H.Kuriyama-E */
                      ,@成約先状況6
                      ,@作業形態CD
                      ,@荷主CD
                      ,@契約期間開始日
                      ,@契約期間終了日
                      ,@発地CD
                      ,@船社CD
                      ,@ルートCD
                      ,@着地CD
                      ,@請求項目CD
                      ,@請求項目通貨CD
                      ,@請求項目単位CD
                      ,@請求項目単価
                      ,@備考
                      ,@運送形態CD
                      ,@発地2CD
                      ,@発地2住所
                      ,@着地2CD
                      ,@着地2住所
                      ,INS.SurchargeCD1
                      ,INS.SurchargeTuukaTaniCD1
                      ,INS.SurchargeGenkaTaniCD1
                      ,INS.SurchargeTanka1
                      ,INS.SurchargeCD2
                      ,INS.SurchargeTuukaTaniCD2
                      ,INS.SurchargeGenkaTaniCD2
                      ,INS.SurchargeTanka2
                      ,INS.SurchargeCD3
                      ,INS.SurchargeTuukaTaniCD3
                      ,INS.SurchargeGenkaTaniCD3
                      ,INS.SurchargeTanka3
                      ,INS.SurchargeCD4
                      ,INS.SurchargeTuukaTaniCD4
                      ,INS.SurchargeGenkaTaniCD4
                      ,INS.SurchargeTanka4
                      ,INS.SurchargeCD5
                      ,INS.SurchargeTuukaTaniCD5
                      ,INS.SurchargeGenkaTaniCD5
                      ,INS.SurchargeTanka5
                      ,INS.SurchargeCD6
                      ,INS.SurchargeTuukaTaniCD6
                      ,INS.SurchargeGenkaTaniCD6
                      ,INS.SurchargeTanka6
                      ,INS.SurchargeCD7
                      ,INS.SurchargeTuukaTaniCD7
                      ,INS.SurchargeGenkaTaniCD7
                      ,INS.SurchargeTanka7
                      ,INS.SurchargeCD8
                      ,INS.SurchargeTuukaTaniCD8
                      ,INS.SurchargeGenkaTaniCD8
                      ,INS.SurchargeTanka8
                      ,INS.SurchargeCD9
                      ,INS.SurchargeTuukaTaniCD9
                      ,INS.SurchargeGenkaTaniCD9
                      ,INS.SurchargeTanka9
                      ,INS.SurchargeCD10
                      ,INS.SurchargeTuukaTaniCD10
                      ,INS.SurchargeGenkaTaniCD10
                      ,INS.SurchargeTanka10
                      ,INS.SurchargeCD11
                      ,INS.SurchargeTuukaTaniCD11
                      ,INS.SurchargeGenkaTaniCD11
                      ,INS.SurchargeTanka11
                      ,INS.SurchargeCD12
                      ,INS.SurchargeTuukaTaniCD12
                      ,INS.SurchargeGenkaTaniCD12
                      ,INS.SurchargeTanka12
                      ,INS.SurchargeCD13
                      ,INS.SurchargeTuukaTaniCD13
                      ,INS.SurchargeGenkaTaniCD13
                      ,INS.SurchargeTanka13
                      ,INS.SurchargeCD14
                      ,INS.SurchargeTuukaTaniCD14
                      ,INS.SurchargeGenkaTaniCD14
                      ,INS.SurchargeTanka14
                      ,INS.SurchargeCD15
                      ,INS.SurchargeTuukaTaniCD15
                      ,INS.SurchargeGenkaTaniCD15
                      ,INS.SurchargeTanka15
                      ,INS.SurchargeCD16
                      ,INS.SurchargeTuukaTaniCD16
                      ,INS.SurchargeGenkaTaniCD16
                      ,INS.SurchargeTanka16
                      ,INS.SurchargeCD17
                      ,INS.SurchargeTuukaTaniCD17
                      ,INS.SurchargeGenkaTaniCD17
                      ,INS.SurchargeTanka17
                      ,INS.SurchargeCD18
                      ,INS.SurchargeTuukaTaniCD18
                      ,INS.SurchargeGenkaTaniCD18
                      ,INS.SurchargeTanka18
                      ,INS.SurchargeCD19
                      ,INS.SurchargeTuukaTaniCD19
                      ,INS.SurchargeGenkaTaniCD19
                      ,INS.SurchargeTanka19
                      ,INS.SurchargeCD20
                      ,INS.SurchargeTuukaTaniCD20
                      ,INS.SurchargeGenkaTaniCD20
                      ,INS.SurchargeTanka20
                      ,@TTS通貨CD
                      ,@TTS単価
                      ,@BASEFREIGHT通貨CD
                      ,@BASEFREIGHT単価
                      ,@GRI通貨CD
                      ,@GRI単価
                      ,@FREETIME
                      ,@FREETIME備考
                      ,@合計概算
                      ,@粗利
                      ,@粗利率
                      ,@サーチャージ改定日
                      ,@D_O_CHARGECD
                      ,@D_O_CHARGE通貨単位CD
                      ,@D_O_CHARGE単位CD
                      ,@D_O_CHARGE単価
                      ,@連携状態FLG
                      ,GETDATE()      -- @FGC_CreateDate
                      ,@in_tanto      -- @FGC_LastModifier
                      ,GETDATE()      -- @FGC_LastModifyDate
                      ,@in_tanto      -- @FGC_Creator
                      ,NULL           -- @FGC_UpdateHelp
                      ,NULL           -- @FGC_Rowversion
                 FROM
                     (
  	  	      SELECT  MAX(CASE WHEN No = 1 THEN SurchargeCD END) AS SurchargeCD1
                            , MAX(CASE WHEN No = 1 THEN SurchargeTuukaTaniCD END) AS SurchargeTuukaTaniCD1
                            , MAX(CASE WHEN No = 1 THEN SurchargeGenkaTaniCD END) AS SurchargeGenkaTaniCD1
                            , MAX(CASE WHEN No = 1 THEN SurchargeTanka END) AS SurchargeTanka1
                            , MAX(CASE WHEN No = 2 THEN SurchargeCD END) AS SurchargeCD2
                            , MAX(CASE WHEN No = 2 THEN SurchargeTuukaTaniCD END) AS SurchargeTuukaTaniCD2
                            , MAX(CASE WHEN No = 2 THEN SurchargeGenkaTaniCD END) AS SurchargeGenkaTaniCD2
                            , MAX(CASE WHEN No = 2 THEN SurchargeTanka END) AS SurchargeTanka2
                            , MAX(CASE WHEN No = 3 THEN SurchargeCD END) AS SurchargeCD3
                            , MAX(CASE WHEN No = 3 THEN SurchargeTuukaTaniCD END) AS SurchargeTuukaTaniCD3
                            , MAX(CASE WHEN No = 3 THEN SurchargeGenkaTaniCD END) AS SurchargeGenkaTaniCD3
                            , MAX(CASE WHEN No = 3 THEN SurchargeTanka END) AS SurchargeTanka3
                            , MAX(CASE WHEN No = 4 THEN SurchargeCD END) AS SurchargeCD4
                            , MAX(CASE WHEN No = 4 THEN SurchargeTuukaTaniCD END) AS SurchargeTuukaTaniCD4
                            , MAX(CASE WHEN No = 4 THEN SurchargeGenkaTaniCD END) AS SurchargeGenkaTaniCD4
                            , MAX(CASE WHEN No = 4 THEN SurchargeTanka END) AS SurchargeTanka4
                            , MAX(CASE WHEN No = 5 THEN SurchargeCD END) AS SurchargeCD5
                            , MAX(CASE WHEN No = 5 THEN SurchargeTuukaTaniCD END) AS SurchargeTuukaTaniCD5
                            , MAX(CASE WHEN No = 5 THEN SurchargeGenkaTaniCD END) AS SurchargeGenkaTaniCD5
                            , MAX(CASE WHEN No = 5 THEN SurchargeTanka END) AS SurchargeTanka5
                            , MAX(CASE WHEN No = 6 THEN SurchargeCD END) AS SurchargeCD6
                            , MAX(CASE WHEN No = 6 THEN SurchargeTuukaTaniCD END) AS SurchargeTuukaTaniCD6
                            , MAX(CASE WHEN No = 6 THEN SurchargeGenkaTaniCD END) AS SurchargeGenkaTaniCD6
                            , MAX(CASE WHEN No = 6 THEN SurchargeTanka END) AS SurchargeTanka6
                            , MAX(CASE WHEN No = 7 THEN SurchargeCD END) AS SurchargeCD7
                            , MAX(CASE WHEN No = 7 THEN SurchargeTuukaTaniCD END) AS SurchargeTuukaTaniCD7
                            , MAX(CASE WHEN No = 7 THEN SurchargeGenkaTaniCD END) AS SurchargeGenkaTaniCD7
                            , MAX(CASE WHEN No = 7 THEN SurchargeTanka END) AS SurchargeTanka7
                            , MAX(CASE WHEN No = 8 THEN SurchargeCD END) AS SurchargeCD8
                            , MAX(CASE WHEN No = 8 THEN SurchargeTuukaTaniCD END) AS SurchargeTuukaTaniCD8
                            , MAX(CASE WHEN No = 8 THEN SurchargeGenkaTaniCD END) AS SurchargeGenkaTaniCD8
                            , MAX(CASE WHEN No = 8 THEN SurchargeTanka END) AS SurchargeTanka8
                            , MAX(CASE WHEN No = 9 THEN SurchargeCD END) AS SurchargeCD9
                            , MAX(CASE WHEN No = 9 THEN SurchargeTuukaTaniCD END) AS SurchargeTuukaTaniCD9
                            , MAX(CASE WHEN No = 9 THEN SurchargeGenkaTaniCD END) AS SurchargeGenkaTaniCD9
                            , MAX(CASE WHEN No = 9 THEN SurchargeTanka END) AS SurchargeTanka9
                            , MAX(CASE WHEN No = 10 THEN SurchargeCD END) AS SurchargeCD10
                            , MAX(CASE WHEN No = 10 THEN SurchargeTuukaTaniCD END) AS SurchargeTuukaTaniCD10
                            , MAX(CASE WHEN No = 10 THEN SurchargeGenkaTaniCD END) AS SurchargeGenkaTaniCD10
                            , MAX(CASE WHEN No = 10 THEN SurchargeTanka END) AS SurchargeTanka10
                            , MAX(CASE WHEN No = 11 THEN SurchargeCD END) AS SurchargeCD11
                            , MAX(CASE WHEN No = 11 THEN SurchargeTuukaTaniCD END) AS SurchargeTuukaTaniCD11
                            , MAX(CASE WHEN No = 11 THEN SurchargeGenkaTaniCD END) AS SurchargeGenkaTaniCD11
                            , MAX(CASE WHEN No = 11 THEN SurchargeTanka END) AS SurchargeTanka11
                            , MAX(CASE WHEN No = 12 THEN SurchargeCD END) AS SurchargeCD12
                            , MAX(CASE WHEN No = 12 THEN SurchargeTuukaTaniCD END) AS SurchargeTuukaTaniCD12
                            , MAX(CASE WHEN No = 12 THEN SurchargeGenkaTaniCD END) AS SurchargeGenkaTaniCD12
                            , MAX(CASE WHEN No = 12 THEN SurchargeTanka END) AS SurchargeTanka12
                            , MAX(CASE WHEN No = 13 THEN SurchargeCD END) AS SurchargeCD13
                            , MAX(CASE WHEN No = 13 THEN SurchargeTuukaTaniCD END) AS SurchargeTuukaTaniCD13
                            , MAX(CASE WHEN No = 13 THEN SurchargeGenkaTaniCD END) AS SurchargeGenkaTaniCD13
                            , MAX(CASE WHEN No = 13 THEN SurchargeTanka END) AS SurchargeTanka13
                            , MAX(CASE WHEN No = 14 THEN SurchargeCD END) AS SurchargeCD14
                            , MAX(CASE WHEN No = 14 THEN SurchargeTuukaTaniCD END) AS SurchargeTuukaTaniCD14
                            , MAX(CASE WHEN No = 14 THEN SurchargeGenkaTaniCD END) AS SurchargeGenkaTaniCD14
                            , MAX(CASE WHEN No = 14 THEN SurchargeTanka END) AS SurchargeTanka14
                            , MAX(CASE WHEN No = 15 THEN SurchargeCD END) AS SurchargeCD15
                            , MAX(CASE WHEN No = 15 THEN SurchargeTuukaTaniCD END) AS SurchargeTuukaTaniCD15
                            , MAX(CASE WHEN No = 15 THEN SurchargeGenkaTaniCD END) AS SurchargeGenkaTaniCD15
                            , MAX(CASE WHEN No = 15 THEN SurchargeTanka END) AS SurchargeTanka15
                            , MAX(CASE WHEN No = 16 THEN SurchargeCD END) AS SurchargeCD16
                            , MAX(CASE WHEN No = 16 THEN SurchargeTuukaTaniCD END) AS SurchargeTuukaTaniCD16
                            , MAX(CASE WHEN No = 16 THEN SurchargeGenkaTaniCD END) AS SurchargeGenkaTaniCD16
                            , MAX(CASE WHEN No = 16 THEN SurchargeTanka END) AS SurchargeTanka16
                            , MAX(CASE WHEN No = 17 THEN SurchargeCD END) AS SurchargeCD17
                            , MAX(CASE WHEN No = 17 THEN SurchargeTuukaTaniCD END) AS SurchargeTuukaTaniCD17
                            , MAX(CASE WHEN No = 17 THEN SurchargeGenkaTaniCD END) AS SurchargeGenkaTaniCD17
                            , MAX(CASE WHEN No = 17 THEN SurchargeTanka END) AS SurchargeTanka17
                            , MAX(CASE WHEN No = 18 THEN SurchargeCD END) AS SurchargeCD18
                            , MAX(CASE WHEN No = 18 THEN SurchargeTuukaTaniCD END) AS SurchargeTuukaTaniCD18
                            , MAX(CASE WHEN No = 18 THEN SurchargeGenkaTaniCD END) AS SurchargeGenkaTaniCD18
                            , MAX(CASE WHEN No = 18 THEN SurchargeTanka END) AS SurchargeTanka18
                            , MAX(CASE WHEN No = 19 THEN SurchargeCD END) AS SurchargeCD19
                            , MAX(CASE WHEN No = 19 THEN SurchargeTuukaTaniCD END) AS SurchargeTuukaTaniCD19
                            , MAX(CASE WHEN No = 19 THEN SurchargeGenkaTaniCD END) AS SurchargeGenkaTaniCD19
                            , MAX(CASE WHEN No = 19 THEN SurchargeTanka END) AS SurchargeTanka19
                            , MAX(CASE WHEN No = 20 THEN SurchargeCD END) AS SurchargeCD20
                            , MAX(CASE WHEN No = 20 THEN SurchargeTuukaTaniCD END) AS SurchargeTuukaTaniCD20
                            , MAX(CASE WHEN No = 20 THEN SurchargeGenkaTaniCD END) AS SurchargeGenkaTaniCD20
                            , MAX(CASE WHEN No = 20 THEN SurchargeTanka END) AS SurchargeTanka20
              FROM #TEMP_MITUMORI_DETAIL
             )  INS



      FETCH NEXT FROM cur
        INTO
            @WK_管理NO
           ,@使用ユーザ
           ,@仕入売価
           ,@管理NO
           ,@担当者CD
           ,@処理区分
           ,@成約NO
           ,@成約NO枝番
           ,@成約NO行番
           ,@貨物区分
           ,@契約顧客区分
           ,@請求先CD
           ,@成約先状況1
           ,@成約先状況2
           ,@成約先状況3
           ,@成約先状況4
           ,@成約先状況5
           ,@成約先状況6
           ,@作業形態CD
           ,@荷主CD
           ,@契約期間開始日
           ,@契約期間終了日
           ,@発地CD
           ,@船社CD
           ,@ルートCD
           ,@着地CD
           ,@請求項目CD
           ,@請求項目通貨CD
           ,@請求項目単位CD
           ,@請求項目単価
           ,@備考
           ,@運送形態CD
           ,@発地2CD
           ,@発地2住所
           ,@着地2CD
           ,@着地2住所
           ,@CHARGECD1
           ,@CHARGE通貨単位CD1
           ,@CHARGE単位CD1
           ,@CHARGE単価1
           ,@CHARGECD2
           ,@CHARGE通貨単位CD2
           ,@CHARGE単位CD2
           ,@CHARGE単価2
           ,@CHARGECD3
           ,@CHARGE通貨単位CD3
           ,@CHARGE単位CD3
           ,@CHARGE単価3
           ,@CHARGECD4
           ,@CHARGE通貨単位CD4
           ,@CHARGE単位CD4
           ,@CHARGE単価4
           ,@CHARGECD5
           ,@CHARGE通貨単位CD5
           ,@CHARGE単位CD5
           ,@CHARGE単価5
           ,@CHARGECD6
           ,@CHARGE通貨単位CD6
           ,@CHARGE単位CD6
           ,@CHARGE単価6
           ,@CHARGECD7
           ,@CHARGE通貨単位CD7
           ,@CHARGE単位CD7
           ,@CHARGE単価7
           ,@CHARGECD8
           ,@CHARGE通貨単位CD8
           ,@CHARGE単位CD8
           ,@CHARGE単価8
           ,@CHARGECD9
           ,@CHARGE通貨単位CD9
           ,@CHARGE単位CD9
           ,@CHARGE単価9
           ,@CHARGECD10
           ,@CHARGE通貨単位CD10
           ,@CHARGE単位CD10
           ,@CHARGE単価10
           ,@CHARGECD11
           ,@CHARGE通貨単位CD11
           ,@CHARGE単位CD11
           ,@CHARGE単価11
           ,@CHARGECD12
           ,@CHARGE通貨単位CD12
           ,@CHARGE単位CD12
           ,@CHARGE単価12
           ,@CHARGECD13
           ,@CHARGE通貨単位CD13
           ,@CHARGE単位CD13
           ,@CHARGE単価13
           ,@CHARGECD14
           ,@CHARGE通貨単位CD14
           ,@CHARGE単位CD14
           ,@CHARGE単価14
           ,@CHARGECD15
           ,@CHARGE通貨単位CD15
           ,@CHARGE単位CD15
           ,@CHARGE単価15
           ,@CHARGECD16
           ,@CHARGE通貨単位CD16
           ,@CHARGE単位CD16
           ,@CHARGE単価16
           ,@CHARGECD17
           ,@CHARGE通貨単位CD17
           ,@CHARGE単位CD17
           ,@CHARGE単価17
           ,@CHARGECD18
           ,@CHARGE通貨単位CD18
           ,@CHARGE単位CD18
           ,@CHARGE単価18
           ,@CHARGECD19
           ,@CHARGE通貨単位CD19
           ,@CHARGE単位CD19
           ,@CHARGE単価19
           ,@CHARGECD20
           ,@CHARGE通貨単位CD20
           ,@CHARGE単位CD20
           ,@CHARGE単価20
           ,@TTS通貨CD
           ,@TTS単価
           ,@BASEFREIGHT通貨CD
           ,@BASEFREIGHT単価
           ,@GRI通貨CD
           ,@GRI単価
           ,@FREETIME
           ,@FREETIME備考
           ,@合計概算
           ,@粗利
           ,@粗利率
           ,@サーチャージ改定日 
           ,@D_O_CHARGECD
           ,@D_O_CHARGE通貨単位CD
           ,@D_O_CHARGE単位CD
           ,@D_O_CHARGE単価
           ,@連携状態FLG
           ,@並び順_契約期間開始日
           ,@並び順_契約期間終了日
           ,@並び順_発地CD
           ,@並び順_船社CD
           ,@並び順_ルートCD
           ,@並び順_着地CD
           ,@並び順_FREETIME
           ,@並び順_請求項目単位CD
           ,@FAKフラグ
           ,@仕入請求先CD;
    END; --Loop処理の終了



    --退避していた（#TEMP_T_見積明細情報）必要な項目をT_見積明細情報に更新
    UPDATE T_見積
       SET T_見積.BAY連携最終更新日時=TEMP_見積.BAY連携最終更新日時
      FROM T_見積明細情報 T_見積
           INNER JOIN #TEMP_T_見積明細情報 TEMP_見積
                   ON T_見積.見積NO     = TEMP_見積.見積NO
                  AND T_見積.成約NO     = TEMP_見積.成約NO
                  AND T_見積.成約NO行 = TEMP_見積.成約NO行
     WHERE T_見積.見積NO = @in_mitumori_no;

--EXECUTE [loopback].[TESTSYSTEM].[dbo].[P_INS_T_SYSTEM_LOG] 1 , 'Update後'  ,'' ,''


	--** 明細情報の削除 **-- 
    -- 変数
    DECLARE @削除対象件数_明細 INT;
    SELECT
      @削除対象件数_明細 = COUNT(*)
    FROM 
      #TEMP_DETAIL_DEL_JSON;
	IF @削除対象件数_明細 > 0
    BEGIN
      DECLARE @更新件数_明細 INT = 0;

	  -- 見積条件の削除
	  DELETE FROM T_見積明細情報
	  WHERE
            T_見積明細情報.見積NO = @in_mitumori_no 
	    AND EXISTS (SELECT 1 FROM #TEMP_DETAIL_DEL_JSON B WHERE B.管理NO = T_見積明細情報.管理NO);
        
	  SET @更新件数_明細 = @@ROWCOUNT;
      -- 仕入が変更されている場合は、排他エラーとして終了
      IF @更新件数_明細 <> @削除対象件数_明細
      BEGIN
        SET @out_return = 0;  -- 異常終了
        SET @out_message = '排他エラー' + '(削除対象件数:' + CONVERT(NVARCHAR, @削除対象件数_明細) + ', 更新件数:' + CONVERT(NVARCHAR, @更新件数_明細) + ')';
        RETURN;
      END;
    END;

/* 2024/09/13 毎回Workから作成するように修正 Nomoto-S*/
--	--** 見積条件の削除 **--
--	DECLARE @削除対象件数_条件 INT = 0;
--    SELECT
--      @削除対象件数_条件 = COUNT(*)
--    FROM 
--      #TEMP_JOKEN_DEL_JSON;
--	
--	IF @削除対象件数_条件 > 0
--    BEGIN
--      DECLARE @更新件数_条件削除 INT = 0;
--
--	  -- 見積条件の削除
--	  DELETE FROM T_見積条件情報
--	  WHERE
--            T_見積条件情報.見積NO = @in_mitumori_no 
--	    AND EXISTS (SELECT 1 FROM #TEMP_JOKEN_DEL_JSON B WHERE B.行NO = T_見積条件情報.行NO);
--        
--	  SET @更新件数_条件削除 = @@ROWCOUNT;
--      -- 仕入が変更されている場合は、排他エラーとして終了
--      IF @更新件数_条件削除 <> @削除対象件数_条件
--      BEGIN
--        SET @out_return = 0;  -- 異常終了
--        SET @out_message = '排他エラー' + '(削除対象件数:' + CONVERT(NVARCHAR, @削除対象件数_条件) + ', 更新件数:' + CONVERT(NVARCHAR, @更新件数_条件削除) + ')';
--        RETURN;
--      END;
--    END;
--
--	--** 見積条件の更新 **--
--	DECLARE @更新対象件数_条件 INT;
--    SELECT
--      @更新対象件数_条件 = COUNT(*)
--    FROM 
--      #TEMP_JOKEN_UPD_JSON;
--	
--	IF @更新対象件数_条件 > 0
--    BEGIN
--      DECLARE @更新件数_条件更新 INT = 0;
--
--	  -- 見積条件の更新
--      UPDATE T_見積条件情報 
--      SET
--        [行NO] = UPD.[画面_行NO]
--      , [条件内容] = UPD.[条件内容]
--      , [FGC_LastModifier] = @in_tanto
--      , [FGC_LastModifyDate] = GETDATE()
--      FROM
--        #TEMP_JOKEN_UPD_JSON AS UPD
--      WHERE
--          T_見積条件情報.[見積NO] = @in_mitumori_no    -- 見積NO
--	  AND T_見積条件情報.[行NO] = UPD.[行NO]           -- 行NO
--      AND T_見積条件情報.[FGC_LastModifyDate] <= @in_haitaDate;
--
--	  SET @更新件数_条件更新 = @@ROWCOUNT;
--      -- 見積条件が変更されている場合は、排他エラーとして終了
--      IF @更新件数_条件更新 <> @更新対象件数_条件
--      BEGIN
--        SET @out_return = 0;  -- 異常終了
--        SET @out_message = '排他エラー' + '(更新対象件数:' + CONVERT(NVARCHAR, @更新対象件数_条件) + ', 更新件数:' + CONVERT(NVARCHAR, @更新件数_条件更新) + ')';
--        RETURN;
--      END;
--    END;
--
    DELETE FROM T_見積条件情報 
    WHERE 見積NO=@in_mitumori_no

	--** 見積条件の登録 **--
	INSERT INTO T_見積条件情報
    SELECT
        @in_mitumori_no
	  , 画面_行NO
	  , 条件内容
	  , GETDATE()
      , @in_tanto
      , GETDATE()
      , @in_tanto
	  , NULL
	  , NULL
    FROM
      #TEMP_JOKEN_ALL_JSON
/*2024/09/13 毎回Workから作成するように修正 Nomoto-E*/

	
    SET @out_return = 1;  -- 正常終了

  END TRY  
  BEGIN CATCH 
    SET @out_return = 0;  -- 異常終了
    SET @out_message = ERROR_MESSAGE();
  END CATCH;
END;
GO

