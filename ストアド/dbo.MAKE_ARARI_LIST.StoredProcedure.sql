USE [testfg]
GO

/****** Object:  StoredProcedure [dbo].[MAKE_ARARI_LIST]    Script Date: 2025/07/31 17:10:05 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

/**************************************************************
'*機能：粗利リスト出力用データを作成
'*      ①T_見積明細情報から必要情報をT_粗利明細情報に登録
'*      ②T_粗利明細情報の仕入を最新化
'*      ③T_粗利明細情報の売価を最新化
'*      ④粗利再計算
'*
'*作成者：H.N
'*作成日：2024/12/17
'*更新日：
'**************************************************************/
CREATE PROCEDURE [dbo].[MAKE_ARARI_LIST]
  @out_return BIT OUTPUT
, @out_message NVARCHAR(MAX) OUTPUT
AS
BEGIN
  BEGIN TRY

    DECLARE @処理日         NVARCHAR(8)

    DECLARE @粗利処理日     NVARCHAR(8)
    DECLARE @粗利見積NO     NVARCHAR(14)
    DECLARE @粗利管理NO     NVARCHAR(36)
    DECLARE @粗利担当者CD   NVARCHAR(30)
    DECLARE @粗利処理区分   NVARCHAR(1)
    DECLARE @粗利成約NO     NVARCHAR(12)
    DECLARE @粗利成約NO枝番 NVARCHAR(4)
    DECLARE @粗利成約NO行   NVARCHAR(2)
    DECLARE @粗利貨物区分   NVARCHAR(1)
    DECLARE @粗利契約顧客区分 NVARCHAR(1)
    DECLARE @粗利請求先CD    NVARCHAR(9)
    DECLARE @粗利成約先状況1 NVARCHAR(50)
    DECLARE @粗利成約先状況2 NVARCHAR(50)
    DECLARE @粗利成約先状況3 NVARCHAR(50)
    DECLARE @粗利成約先状況4 NVARCHAR(50)
    DECLARE @粗利成約先状況5 NVARCHAR(50)
    DECLARE @粗利成約先状況6 NVARCHAR(50)
    DECLARE @粗利作業形態CD  NVARCHAR(4)
    DECLARE @粗利荷主CD      NVARCHAR(10)
    DECLARE @粗利契約期間開始日 date
    DECLARE @粗利契約期間終了日 date
    DECLARE @粗利発地CD      NVARCHAR(5)
    DECLARE @粗利船社CD      NVARCHAR(3)
    DECLARE @粗利ルートCD    NVARCHAR(5)
    DECLARE @粗利着地CD      NVARCHAR(5)
    DECLARE @粗利請求項目CD  NVARCHAR(4)
    DECLARE @粗利請求項目通貨CD NVARCHAR(4)
    DECLARE @粗利請求項目単位CD NVARCHAR(4)
    DECLARE @粗利請求項目単価 DECIMAL(12,0)
    DECLARE @粗利備考         NVARCHAR(100)
    DECLARE @粗利運送形態CD   NVARCHAR(4)
    DECLARE @粗利発地2CD      NVARCHAR(5)
    DECLARE @粗利発地2住所    NVARCHAR(100)
    DECLARE @粗利着地2CD      NVARCHAR(5)
    DECLARE @粗利着地2住所    NVARCHAR(100)
    DECLARE @粗利CHARGECD1    NVARCHAR(4)
    DECLARE @粗利CHARGE通貨単位CD1 NVARCHAR(4)
    DECLARE @粗利CHARGE単位CD1 NVARCHAR(4)
    DECLARE @粗利CHARGE単価1   DECIMAL(12,0)
    DECLARE @粗利CHARGECD2     NVARCHAR(4)
    DECLARE @粗利CHARGE通貨単位CD2 NVARCHAR(4)
    DECLARE @粗利CHARGE単位CD2     NVARCHAR(4)
    DECLARE @粗利CHARGE単価2       DECIMAL(12,0)
    DECLARE @粗利CHARGECD3         NVARCHAR(4)
    DECLARE @粗利CHARGE通貨単位CD3 NVARCHAR(4)
    DECLARE @粗利CHARGE単位CD3     NVARCHAR(4)
    DECLARE @粗利CHARGE単価3       DECIMAL(12,0)
    DECLARE @粗利CHARGECD4         NVARCHAR(4)
    DECLARE @粗利CHARGE通貨単位CD4 NVARCHAR(4)
    DECLARE @粗利CHARGE単位CD4     NVARCHAR(4)
    DECLARE @粗利CHARGE単価4       DECIMAL(12,0)
    DECLARE @粗利CHARGECD5         NVARCHAR(4)
    DECLARE @粗利CHARGE通貨単位CD5 NVARCHAR(4)
    DECLARE @粗利CHARGE単位CD5     NVARCHAR(4)
    DECLARE @粗利CHARGE単価5       DECIMAL(12,0)
    DECLARE @粗利CHARGECD6         NVARCHAR(4)
    DECLARE @粗利CHARGE通貨単位CD6 NVARCHAR(4)
    DECLARE @粗利CHARGE単位CD6     NVARCHAR(4)
    DECLARE @粗利CHARGE単価6       DECIMAL(12,0)
    DECLARE @粗利CHARGECD7         NVARCHAR(4)
    DECLARE @粗利CHARGE通貨単位CD7 NVARCHAR(4)
    DECLARE @粗利CHARGE単位CD7     NVARCHAR(4)
    DECLARE @粗利CHARGE単価7       DECIMAL(12,0)
    DECLARE @粗利CHARGECD8         NVARCHAR(4)
    DECLARE @粗利CHARGE通貨単位CD8 NVARCHAR(4)
    DECLARE @粗利CHARGE単位CD8     NVARCHAR(4)
    DECLARE @粗利CHARGE単価8       DECIMAL(12,0)
    DECLARE @粗利CHARGECD9         NVARCHAR(4)
    DECLARE @粗利CHARGE通貨単位CD9 NVARCHAR(4)
    DECLARE @粗利CHARGE単位CD9     NVARCHAR(4)
    DECLARE @粗利CHARGE単価9       DECIMAL(12,0)
    DECLARE @粗利CHARGECD10        NVARCHAR(4)
    DECLARE @粗利CHARGE通貨単位CD10 NVARCHAR(4)
    DECLARE @粗利CHARGE単位CD10     NVARCHAR(4)
    DECLARE @粗利CHARGE単価10       DECIMAL(12,0)
    DECLARE @粗利CHARGECD11         NVARCHAR(4)
    DECLARE @粗利CHARGE通貨単位CD11 NVARCHAR(4)
    DECLARE @粗利CHARGE単位CD11     NVARCHAR(4)
    DECLARE @粗利CHARGE単価11       DECIMAL(12,0)
    DECLARE @粗利CHARGECD12         NVARCHAR(4)
    DECLARE @粗利CHARGE通貨単位CD12 NVARCHAR(4)
    DECLARE @粗利CHARGE単位CD12     NVARCHAR(4)
    DECLARE @粗利CHARGE単価12       DECIMAL(12,0)
    DECLARE @粗利CHARGECD13         NVARCHAR(4)
    DECLARE @粗利CHARGE通貨単位CD13 NVARCHAR(4)
    DECLARE @粗利CHARGE単位CD13     NVARCHAR(4)
    DECLARE @粗利CHARGE単価13       DECIMAL(12,0)
    DECLARE @粗利CHARGECD14         NVARCHAR(4)
    DECLARE @粗利CHARGE通貨単位CD14 NVARCHAR(4)
    DECLARE @粗利CHARGE単位CD14     NVARCHAR(4)
    DECLARE @粗利CHARGE単価14       DECIMAL(12,0)
    DECLARE @粗利CHARGECD15         NVARCHAR(4)
    DECLARE @粗利CHARGE通貨単位CD15 NVARCHAR(4)
    DECLARE @粗利CHARGE単位CD15     NVARCHAR(4)
    DECLARE @粗利CHARGE単価15       DECIMAL(12,0)
    DECLARE @粗利CHARGECD16         NVARCHAR(4)
    DECLARE @粗利CHARGE通貨単位CD16 NVARCHAR(4)
    DECLARE @粗利CHARGE単位CD16     NVARCHAR(4)
    DECLARE @粗利CHARGE単価16       DECIMAL(12,0)
    DECLARE @粗利CHARGECD17         NVARCHAR(4)
    DECLARE @粗利CHARGE通貨単位CD17 NVARCHAR(4)
    DECLARE @粗利CHARGE単位CD17     NVARCHAR(4)
    DECLARE @粗利CHARGE単価17       DECIMAL(12,0)
    DECLARE @粗利CHARGECD18         NVARCHAR(4)
    DECLARE @粗利CHARGE通貨単位CD18 NVARCHAR(4)
    DECLARE @粗利CHARGE単位CD18     NVARCHAR(4)
    DECLARE @粗利CHARGE単価18       DECIMAL(12,0)
    DECLARE @粗利CHARGECD19         NVARCHAR(4)
    DECLARE @粗利CHARGE通貨単位CD19 NVARCHAR(4)
    DECLARE @粗利CHARGE単位CD19     NVARCHAR(4)
    DECLARE @粗利CHARGE単価19       DECIMAL(12,0)
    DECLARE @粗利CHARGECD20         NVARCHAR(4)
    DECLARE @粗利CHARGE通貨単位CD20 NVARCHAR(4)
    DECLARE @粗利CHARGE単位CD20     NVARCHAR(4)
    DECLARE @粗利CHARGE単価20       DECIMAL(12,0)
    DECLARE @粗利TTS通貨CD          NVARCHAR(4)
    DECLARE @粗利TTS単価            DECIMAL(12,0)
    DECLARE @粗利BASEFREIGHT通貨CD  NVARCHAR(4)
    DECLARE @粗利BASEFREIGHT単価    DECIMAL(12,0)
    DECLARE @粗利GRI通貨CD          NVARCHAR(4)
    DECLARE @粗利GRI単価            DECIMAL(12,0)
    DECLARE @粗利FREETIME           NVARCHAR(10)
    DECLARE @粗利FREETIME備考       NVARCHAR(100)
    DECLARE @粗利合計概算           DECIMAL(12,0)
    DECLARE @粗利粗利               DECIMAL(12,0)
    DECLARE @粗利粗利率             DECIMAL(12,0)
    DECLARE @粗利サーチャージ改定日 DATE
    DECLARE @粗利D_O_CHARGECD       NVARCHAR(4)
    DECLARE @粗利D_O_CHARGE通貨単位CD NVARCHAR(4)
    DECLARE @粗利D_O_CHARGE単位CD     NVARCHAR(4)
    DECLARE @粗利D_O_CHARGE単価       DECIMAL(12,0)
    DECLARE @粗利連携状態FLG          NVARCHAR(1)
    DECLARE @粗利BAY連携最終更新日時  DATETIME
    DECLARE @粗利FGC_Creator          NVARCHAR(500)
    DECLARE @粗利FGC_CreateDate       DATETIME
    DECLARE @粗利FGC_LastModifier     NVARCHAR(500)
    DECLARE @粗利FGC_LastModifyDate   DATETIME


    DECLARE @UPD仕入管理NO   nvarchar(36)
    DECLARE @UPD売価管理NO   nvarchar(36)


    DECLARE @OUT_CHARGECD   NVARCHAR(4)
    DECLARE @OUT_CHARGE通貨単位CD NVARCHAR(4)
    DECLARE @OUT_CHARGE単位CD NVARCHAR(4)
    DECLARE @OUT_CHARGE単価   DECIMAL(12, 0)

    --計算時に使用する変数
    DECLARE @JPY_サーチャージ合計 DECIMAL(12,0)
    DECLARE @USD_サーチャージ合計 DECIMAL(12,0)
    DECLARE @売上合計概算         DECIMAL(12,0)
    DECLARE @仕入合計概算         DECIMAL(12,0)

    DECLARE @原価項目通貨CD NVARCHAR(4);
    DECLARE @原価項目単価 DECIMAL(12, 0);
    DECLARE @原価TTS通貨CD NVARCHAR(4);
    DECLARE @原価TTS単価 DECIMAL(12, 0);

	--　仕入金額の計算方法変更➀ 2025.05.08　▽
    DECLARE @JPY_DOCFEE合計 DECIMAL(12,0)
    DECLARE @USD_DOCFEE合計 DECIMAL(12,0)
	--　仕入金額の計算方法変更➀ 2025.05.08　△

    DECLARE @RECCNT      DECIMAL(12,0)


/*
declare @errmsg nvarchar(max)
EXECUTE [loopback].[TESTSYSTEM].[dbo].[P_INS_T_SYSTEM_LOG] 1 , 'Start'  ,'' ,''
set @errmsg = ' @WK_管理NO:' +  @in_WK_管理NO
*/
EXECUTE [loopback].[TESTSYSTEM].[dbo].[P_INS_T_SYSTEM_LOG] 1 , 'MAKE_ARARI_LIST_Start'  ,'' ,''


   SET @処理日 = CONVERT(NVARCHAR,GETDATE(),112)


    ----①T_見積明細情報から必要情報をT_粗利明細情報に登録----
    DELETE T_粗利明細情報 WHERE 処理日 = @処理日
    Insert into T_粗利明細情報
           SELECT    
                 @処理日 --処理日
                ,見積NO
                ,管理NO
                ,担当者CD
                ,処理区分
                ,成約NO
                ,成約NO枝番
                ,成約NO行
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
                ,BAY連携最終更新日時
                ,'SYSTEM'     -- FGC_Creator
                ,GETDATE()    -- FGC_CreateDate
                ,'SYSTEM'     -- FGC_LastModifier
                ,GETDATE()    -- FGC_LastModifyDate
           FROM T_見積明細情報
          WHERE 契約期間終了日>=convert(date,getdate())
--            AND 成約NO LIKE 'F%'                 -- 条件：Bay同期済(=成約NOの体系がSuperBay）
--            AND BAY連携最終更新日時 IS NOT NULL  --このあたりの条件は最終仕様確定後に要確認

    ----②T_粗利明細情報の仕入を最新化----

    --T_粗利明細情報のKey項目及び最新仕入を取得しに行く参照Keyを取得
/*
         BEGIN
           SELECT TOP 1
                  @UPD仕入管理NO = 管理NO
             FROM T_仕入SB連携情報  T_仕入SB
            WHERE T_仕入SB.ルートCD    = @見積ルートCD
              AND T_仕入SB.船社CD      = @見積船社CD
              AND T_仕入SB.発地CD      = @見積発地CD
              AND T_仕入SB.着地CD      = @見積着地CD
              AND T_仕入SB.作業形態CD  = @見積作業形態CD
              AND T_仕入SB.原価項目単位CD  = @見積請求項目単位CD
              AND T_仕入SB.請求先CD    = @見積請求先CD
              AND (T_仕入SB.成約先状況5 = '' OR T_仕入SB.成約先状況5 IS NULL)
        ORDER BY 契約期間終了日 DESC
               , 契約期間開始日 DESC;
*/

    -- カーソル宣言
    DECLARE cur CURSOR
      LOCAL FAST_FORWARD 
    FOR
      SELECT  処理日
             ,見積NO
             ,管理NO
             ,成約NO
             ,成約NO枝番
             ,成約NO行
             ,ルートCD
             ,船社CD
             ,発地CD
             ,着地CD
             ,作業形態CD
             ,請求項目単位CD
        FROM T_粗利明細情報
       WHERE 処理日= @処理日
    ORDER BY 見積NO
            ,管理NO
            ,成約NO
            ,成約NO枝番
            ,成約NO行;

    OPEN cur;

    FETCH NEXT FROM cur
     INTO @粗利処理日
         ,@粗利見積NO
         ,@粗利管理NO
         ,@粗利成約NO
         ,@粗利成約NO枝番
         ,@粗利成約NO行
         ,@粗利ルートCD
         ,@粗利船社CD
         ,@粗利発地CD
         ,@粗利着地CD
         ,@粗利作業形態CD
         ,@粗利請求項目単位CD

     WHILE @@FETCH_STATUS = 0
     BEGIN

       SELECT TOP 1
              @UPD仕入管理NO = 管理NO
         FROM T_仕入SB連携情報  T_仕入SB
        WHERE T_仕入SB.ルートCD        = @粗利ルートCD
          AND T_仕入SB.船社CD          = @粗利船社CD
          AND T_仕入SB.発地CD          = @粗利発地CD
          AND T_仕入SB.着地CD          = @粗利着地CD
          AND T_仕入SB.作業形態CD      = @粗利作業形態CD
          AND T_仕入SB.原価項目単位CD  = @粗利請求項目単位CD
          AND T_仕入SB.請求先CD        = (SELECT 請求先CD FROM T_仕入情報 WHERE 管理NO = @粗利管理NO)
		  --　Freight区分を条件に追加 2025.07.31　▽
		  AND T_仕入SB.Freight区分     = (SELECT Freight区分 FROM T_仕入情報 WHERE 管理NO = @粗利管理NO)
		  --　Freight区分を条件に追加 2025.07.31　△
     ORDER BY 契約期間終了日 DESC
            , 契約期間開始日 DESC;
/*
EXECUTE [loopback].[TESTSYSTEM].[dbo].[P_INS_T_SYSTEM_LOG] 1 , '@粗利ルートCD:'  ,'' ,''
EXECUTE [loopback].[TESTSYSTEM].[dbo].[P_INS_T_SYSTEM_LOG] 1 ,  @粗利ルートCD ,'' ,''

EXECUTE [loopback].[TESTSYSTEM].[dbo].[P_INS_T_SYSTEM_LOG] 1 , '@粗利船社CD:'  ,'' ,''
EXECUTE [loopback].[TESTSYSTEM].[dbo].[P_INS_T_SYSTEM_LOG] 1 ,  @粗利船社CD ,'' ,''

EXECUTE [loopback].[TESTSYSTEM].[dbo].[P_INS_T_SYSTEM_LOG] 1 , '@粗利発地CD:'  ,'' ,''
EXECUTE [loopback].[TESTSYSTEM].[dbo].[P_INS_T_SYSTEM_LOG] 1 ,  @粗利発地CD ,'' ,''

EXECUTE [loopback].[TESTSYSTEM].[dbo].[P_INS_T_SYSTEM_LOG] 1 , '@粗利着地CD:'  ,'' ,''
EXECUTE [loopback].[TESTSYSTEM].[dbo].[P_INS_T_SYSTEM_LOG] 1 ,  @粗利着地CD ,'' ,''

EXECUTE [loopback].[TESTSYSTEM].[dbo].[P_INS_T_SYSTEM_LOG] 1 , '@粗利作業形態CD:'  ,'' ,''
EXECUTE [loopback].[TESTSYSTEM].[dbo].[P_INS_T_SYSTEM_LOG] 1 ,  @粗利作業形態CD ,'' ,''

EXECUTE [loopback].[TESTSYSTEM].[dbo].[P_INS_T_SYSTEM_LOG] 1 , '@粗利請求項目単位CD:'  ,'' ,''
EXECUTE [loopback].[TESTSYSTEM].[dbo].[P_INS_T_SYSTEM_LOG] 1 ,  @粗利請求項目単位CD ,'' ,''

EXECUTE [loopback].[TESTSYSTEM].[dbo].[P_INS_T_SYSTEM_LOG] 1 , '@粗利管理NO:'  ,'' ,''
EXECUTE [loopback].[TESTSYSTEM].[dbo].[P_INS_T_SYSTEM_LOG] 1 ,  @粗利管理NO ,'' ,''
*/

     IF @UPD仕入管理NO IS NOT NULL
       BEGIN
         UPDATE T_粗利明細情報
            SET 管理NO     = @UPD仕入管理NO
          WHERE 処理日     = @粗利処理日
            AND 見積NO     = @粗利見積NO
            AND 管理NO     = @粗利管理NO
            AND 成約NO     = @粗利成約NO
            AND 成約NO枝番 = @粗利成約NO枝番
            AND 成約NO行   = @粗利成約NO行
       END

      FETCH NEXT FROM cur
       INTO @粗利処理日
           ,@粗利見積NO
           ,@粗利管理NO
           ,@粗利成約NO
           ,@粗利成約NO枝番
           ,@粗利成約NO行
           ,@粗利ルートCD
           ,@粗利船社CD
           ,@粗利発地CD
           ,@粗利着地CD
           ,@粗利作業形態CD
           ,@粗利請求項目単位CD

     END
     CLOSE cur;
     DEALLOCATE cur;

     ----------売価の更新処理----------
     DECLARE curBaika CURSOR
       LOCAL FAST_FORWARD 
     FOR
       SELECT 
              処理日
             ,見積NO
             ,管理NO
             ,担当者CD
             ,処理区分
             ,成約NO
             ,成約NO枝番
             ,成約NO行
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
             ,BAY連携最終更新日時
             ,FGC_Creator
             ,FGC_CreateDate
             ,FGC_LastModifier
             ,FGC_LastModifyDate
         FROM T_粗利明細情報
        WHERE 処理日= @処理日
     ORDER BY 見積NO
             ,成約NO
             ,成約NO行
             
     OPEN curBaika;
       -- 先頭レコード読み込み
     FETCH NEXT FROM curBaika
       INTO @粗利処理日
           ,@粗利見積NO
           ,@粗利管理NO
           ,@粗利担当者CD
           ,@粗利処理区分
           ,@粗利成約NO
           ,@粗利成約NO枝番
           ,@粗利成約NO行
           ,@粗利貨物区分
           ,@粗利契約顧客区分
           ,@粗利請求先CD
           ,@粗利成約先状況1
           ,@粗利成約先状況2
           ,@粗利成約先状況3
           ,@粗利成約先状況4
           ,@粗利成約先状況5
           ,@粗利成約先状況6
           ,@粗利作業形態CD
           ,@粗利荷主CD
           ,@粗利契約期間開始日
           ,@粗利契約期間終了日
           ,@粗利発地CD
           ,@粗利船社CD
           ,@粗利ルートCD
           ,@粗利着地CD
           ,@粗利請求項目CD
           ,@粗利請求項目通貨CD
           ,@粗利請求項目単位CD
           ,@粗利請求項目単価
           ,@粗利備考
           ,@粗利運送形態CD
           ,@粗利発地2CD
           ,@粗利発地2住所
           ,@粗利着地2CD
           ,@粗利着地2住所
           ,@粗利CHARGECD1
           ,@粗利CHARGE通貨単位CD1
           ,@粗利CHARGE単位CD1
           ,@粗利CHARGE単価1
           ,@粗利CHARGECD2
           ,@粗利CHARGE通貨単位CD2 
           ,@粗利CHARGE単位CD2     
           ,@粗利CHARGE単価2       
           ,@粗利CHARGECD3         
           ,@粗利CHARGE通貨単位CD3 
           ,@粗利CHARGE単位CD3     
           ,@粗利CHARGE単価3       
           ,@粗利CHARGECD4         
           ,@粗利CHARGE通貨単位CD4 
           ,@粗利CHARGE単位CD4     
           ,@粗利CHARGE単価4       
           ,@粗利CHARGECD5         
           ,@粗利CHARGE通貨単位CD5 
           ,@粗利CHARGE単位CD5     
           ,@粗利CHARGE単価5       
           ,@粗利CHARGECD6         
           ,@粗利CHARGE通貨単位CD6 
           ,@粗利CHARGE単位CD6     
           ,@粗利CHARGE単価6       
           ,@粗利CHARGECD7         
           ,@粗利CHARGE通貨単位CD7 
           ,@粗利CHARGE単位CD7     
           ,@粗利CHARGE単価7       
           ,@粗利CHARGECD8         
           ,@粗利CHARGE通貨単位CD8 
           ,@粗利CHARGE単位CD8     
           ,@粗利CHARGE単価8       
           ,@粗利CHARGECD9         
           ,@粗利CHARGE通貨単位CD9 
           ,@粗利CHARGE単位CD9     
           ,@粗利CHARGE単価9       
           ,@粗利CHARGECD10        
           ,@粗利CHARGE通貨単位CD10 
           ,@粗利CHARGE単位CD10     
           ,@粗利CHARGE単価10       
           ,@粗利CHARGECD11         
           ,@粗利CHARGE通貨単位CD11 
           ,@粗利CHARGE単位CD11     
           ,@粗利CHARGE単価11       
           ,@粗利CHARGECD12         
           ,@粗利CHARGE通貨単位CD12 
           ,@粗利CHARGE単位CD12     
           ,@粗利CHARGE単価12       
           ,@粗利CHARGECD13         
           ,@粗利CHARGE通貨単位CD13 
           ,@粗利CHARGE単位CD13     
           ,@粗利CHARGE単価13       
           ,@粗利CHARGECD14         
           ,@粗利CHARGE通貨単位CD14 
           ,@粗利CHARGE単位CD14     
           ,@粗利CHARGE単価14       
           ,@粗利CHARGECD15         
           ,@粗利CHARGE通貨単位CD15 
           ,@粗利CHARGE単位CD15     
           ,@粗利CHARGE単価15       
           ,@粗利CHARGECD16         
           ,@粗利CHARGE通貨単位CD16 
           ,@粗利CHARGE単位CD16     
           ,@粗利CHARGE単価16       
           ,@粗利CHARGECD17         
           ,@粗利CHARGE通貨単位CD17 
           ,@粗利CHARGE単位CD17     
           ,@粗利CHARGE単価17       
           ,@粗利CHARGECD18         
           ,@粗利CHARGE通貨単位CD18 
           ,@粗利CHARGE単位CD18     
           ,@粗利CHARGE単価18       
           ,@粗利CHARGECD19         
           ,@粗利CHARGE通貨単位CD19 
           ,@粗利CHARGE単位CD19     
           ,@粗利CHARGE単価19       
           ,@粗利CHARGECD20         
           ,@粗利CHARGE通貨単位CD20 
           ,@粗利CHARGE単位CD20     
           ,@粗利CHARGE単価20       
           ,@粗利TTS通貨CD          
           ,@粗利TTS単価            
           ,@粗利BASEFREIGHT通貨CD  
           ,@粗利BASEFREIGHT単価    
           ,@粗利GRI通貨CD          
           ,@粗利GRI単価            
           ,@粗利FREETIME           
           ,@粗利FREETIME備考       
           ,@粗利合計概算           
           ,@粗利粗利               
           ,@粗利粗利率             
           ,@粗利サーチャージ改定日 
           ,@粗利D_O_CHARGECD       
           ,@粗利D_O_CHARGE通貨単位CD
           ,@粗利D_O_CHARGE単位CD
           ,@粗利D_O_CHARGE単価
           ,@粗利連携状態FLG
           ,@粗利BAY連携最終更新日時
           ,@粗利FGC_Creator
           ,@粗利FGC_CreateDate
           ,@粗利FGC_LastModifier
           ,@粗利FGC_LastModifyDate

    WHILE @@FETCH_STATUS = 0
    BEGIN
      SET @UPD売価管理NO = NULL;
         SELECT TOP 1
                @UPD売価管理NO = 管理NO
           FROM T_売価情報  T_売価
          WHERE T_売価.ルートCD    = @粗利ルートCD
            AND T_売価.船社CD      = @粗利船社CD
            AND T_売価.発地CD      = @粗利発地CD
            AND T_売価.着地CD      = @粗利着地CD
            AND T_売価.作業形態CD  = @粗利作業形態CD
            AND T_売価.原価項目単位CD  = @粗利請求項目単位CD
            AND T_売価.請求先CD    = (SELECT 請求先CD FROM T_仕入情報 WHERE 管理NO =@粗利管理NO)
		  --　Freight区分を条件に追加 2025.07.31　▽
		    AND T_売価.Freight区分 = (SELECT Freight区分 FROM T_仕入情報 WHERE 管理NO = @粗利管理NO)
		  --　Freight区分を条件に追加 2025.07.31　△
       ORDER BY 契約期間終了日 DESC
              , 契約期間開始日 DESC;

EXECUTE [loopback].[TESTSYSTEM].[dbo].[P_INS_T_SYSTEM_LOG] 1 , '@UPD売価管理NO:'  ,'' ,''
EXECUTE [loopback].[TESTSYSTEM].[dbo].[P_INS_T_SYSTEM_LOG] 1 , @UPD売価管理NO  ,'' ,''

      IF @UPD売価管理NO IS NOT NULL 
         --売価の海上運賃を更新しないのは仕様
           BEGIN
             SELECT  @粗利契約期間開始日 =   契約期間開始日
                    ,@粗利契約期間終了日 =   契約期間終了日
               FROM T_売価情報
              WHERE 管理NO = @UPD売価管理NO ;

             --ストアド呼ぶ
           IF    (@粗利CHARGECD1 IS NOT NULL AND @粗利CHARGECD1 <>'' ) AND  (@粗利CHARGE通貨単位CD1 IS NOT NULL AND @粗利CHARGE通貨単位CD1 <> '') 
           BEGIN
             EXEC SP_AIT_GET_BAIKA_SURCHARGE @UPD売価管理NO,@粗利CHARGECD1,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
                SET @粗利CHARGE単価1        = @out_CHARGE単価
             END
           END

           IF    (@粗利CHARGECD2 IS NOT NULL AND @粗利CHARGECD2 <>'' ) AND  (@粗利CHARGE通貨単位CD2 IS NOT NULL AND @粗利CHARGE通貨単位CD2 <> '') 
           BEGIN
             EXEC SP_AIT_GET_BAIKA_SURCHARGE @UPD売価管理NO,@粗利CHARGECD2,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
                SET @粗利CHARGE単価2        = @out_CHARGE単価
             END
           END

           IF    (@粗利CHARGECD3 IS NOT NULL AND @粗利CHARGECD3 <>'' ) AND  (@粗利CHARGE通貨単位CD3 IS NOT NULL AND @粗利CHARGE通貨単位CD3 <> '') 
           BEGIN
             EXEC SP_AIT_GET_BAIKA_SURCHARGE @UPD売価管理NO,@粗利CHARGECD3,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
                SET @粗利CHARGE単価3        = @out_CHARGE単価
             END
           END

           IF    (@粗利CHARGECD4 IS NOT NULL AND @粗利CHARGECD4 <>'' ) AND  (@粗利CHARGE通貨単位CD4 IS NOT NULL AND @粗利CHARGE通貨単位CD4 <> '') 
           BEGIN
             EXEC SP_AIT_GET_BAIKA_SURCHARGE @UPD売価管理NO,@粗利CHARGECD4,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
                SET @粗利CHARGE単価4        = @out_CHARGE単価
             END
           END

           IF    (@粗利CHARGECD5 IS NOT NULL AND @粗利CHARGECD5 <>'' ) AND  (@粗利CHARGE通貨単位CD5 IS NOT NULL AND @粗利CHARGE通貨単位CD5 <> '') 
           BEGIN
             EXEC SP_AIT_GET_BAIKA_SURCHARGE @UPD売価管理NO,@粗利CHARGECD5,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
                SET @粗利CHARGE単価5        = @out_CHARGE単価
             END
           END

           IF    (@粗利CHARGECD6 IS NOT NULL AND @粗利CHARGECD6 <>'' ) AND  (@粗利CHARGE通貨単位CD6 IS NOT NULL AND @粗利CHARGE通貨単位CD6 <> '') 
           BEGIN
             EXEC SP_AIT_GET_BAIKA_SURCHARGE @UPD売価管理NO,@粗利CHARGECD6,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
                SET @粗利CHARGE単価6        = @out_CHARGE単価
             END
           END

           IF    (@粗利CHARGECD7 IS NOT NULL AND @粗利CHARGECD7 <>'' ) AND  (@粗利CHARGE通貨単位CD7 IS NOT NULL AND @粗利CHARGE通貨単位CD7 <> '') 
           BEGIN
             EXEC SP_AIT_GET_BAIKA_SURCHARGE @UPD売価管理NO,@粗利CHARGECD7,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
                SET @粗利CHARGE単価7        = @out_CHARGE単価
             END
           END

           IF    (@粗利CHARGECD8 IS NOT NULL AND @粗利CHARGECD8 <>'' ) AND  (@粗利CHARGE通貨単位CD8 IS NOT NULL AND @粗利CHARGE通貨単位CD8 <> '') 
           BEGIN
             EXEC SP_AIT_GET_BAIKA_SURCHARGE @UPD売価管理NO,@粗利CHARGECD8,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
                SET @粗利CHARGE単価8        = @out_CHARGE単価
             END
           END

           IF    (@粗利CHARGECD9 IS NOT NULL AND @粗利CHARGECD9 <>'' ) AND  (@粗利CHARGE通貨単位CD9 IS NOT NULL AND @粗利CHARGE通貨単位CD9 <> '') 
           BEGIN
             EXEC SP_AIT_GET_BAIKA_SURCHARGE @UPD売価管理NO,@粗利CHARGECD9,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
                SET @粗利CHARGE単価9        = @out_CHARGE単価
             END
           END

           IF    (@粗利CHARGECD10 IS NOT NULL AND @粗利CHARGECD10 <>'' ) AND  (@粗利CHARGE通貨単位CD10 IS NOT NULL AND @粗利CHARGE通貨単位CD10 <> '') 
           BEGIN
             EXEC SP_AIT_GET_BAIKA_SURCHARGE @UPD売価管理NO,@粗利CHARGECD10,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
                SET @粗利CHARGE単価10        = @out_CHARGE単価
             END
           END

           IF    (@粗利CHARGECD11 IS NOT NULL AND @粗利CHARGECD11 <>'' ) AND  (@粗利CHARGE通貨単位CD11 IS NOT NULL AND @粗利CHARGE通貨単位CD11 <> '') 
           BEGIN
             EXEC SP_AIT_GET_BAIKA_SURCHARGE @UPD売価管理NO,@粗利CHARGECD11,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
                SET @粗利CHARGE単価11        = @out_CHARGE単価
             END
           END

           IF    (@粗利CHARGECD12 IS NOT NULL AND @粗利CHARGECD12 <>'' ) AND  (@粗利CHARGE通貨単位CD12 IS NOT NULL AND @粗利CHARGE通貨単位CD12 <> '') 
           BEGIN
             EXEC SP_AIT_GET_BAIKA_SURCHARGE @UPD売価管理NO,@粗利CHARGECD12,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
                SET @粗利CHARGE単価12        = @out_CHARGE単価
             END
           END

           IF    (@粗利CHARGECD13 IS NOT NULL AND @粗利CHARGECD13 <>'' ) AND  (@粗利CHARGE通貨単位CD13 IS NOT NULL AND @粗利CHARGE通貨単位CD13 <> '') 
           BEGIN
             EXEC SP_AIT_GET_BAIKA_SURCHARGE @UPD売価管理NO,@粗利CHARGECD13,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
                SET @粗利CHARGE単価13        = @out_CHARGE単価
             END
           END

           IF    (@粗利CHARGECD14 IS NOT NULL AND @粗利CHARGECD14 <>'' ) AND  (@粗利CHARGE通貨単位CD14 IS NOT NULL AND @粗利CHARGE通貨単位CD14 <> '') 
           BEGIN
             EXEC SP_AIT_GET_BAIKA_SURCHARGE @UPD売価管理NO,@粗利CHARGECD14,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
                SET @粗利CHARGE単価14        = @out_CHARGE単価
             END
           END

           IF    (@粗利CHARGECD15 IS NOT NULL AND @粗利CHARGECD15 <>'' ) AND  (@粗利CHARGE通貨単位CD15 IS NOT NULL AND @粗利CHARGE通貨単位CD15 <> '') 
           BEGIN
             EXEC SP_AIT_GET_BAIKA_SURCHARGE @UPD売価管理NO,@粗利CHARGECD15,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
                SET @粗利CHARGE単価15        = @out_CHARGE単価
             END
           END

           IF    (@粗利CHARGECD16 IS NOT NULL AND @粗利CHARGECD16 <>'' ) AND  (@粗利CHARGE通貨単位CD16 IS NOT NULL AND @粗利CHARGE通貨単位CD16 <> '') 
           BEGIN
             EXEC SP_AIT_GET_BAIKA_SURCHARGE @UPD売価管理NO,@粗利CHARGECD16,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
                SET @粗利CHARGE単価16        = @out_CHARGE単価
             END
           END

           IF    (@粗利CHARGECD17 IS NOT NULL AND @粗利CHARGECD17 <>'' ) AND  (@粗利CHARGE通貨単位CD17 IS NOT NULL AND @粗利CHARGE通貨単位CD17 <> '') 
           BEGIN
             EXEC SP_AIT_GET_BAIKA_SURCHARGE @UPD売価管理NO,@粗利CHARGECD17,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
                SET @粗利CHARGE単価17        = @out_CHARGE単価
             END
           END

           IF    (@粗利CHARGECD18 IS NOT NULL AND @粗利CHARGECD18 <>'' ) AND  (@粗利CHARGE通貨単位CD18 IS NOT NULL AND @粗利CHARGE通貨単位CD18 <> '') 
           BEGIN
             EXEC SP_AIT_GET_BAIKA_SURCHARGE @UPD売価管理NO,@粗利CHARGECD18,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
                SET @粗利CHARGE単価18        = @out_CHARGE単価
             END
           END

           IF    (@粗利CHARGECD19 IS NOT NULL AND @粗利CHARGECD19 <>'' ) AND  (@粗利CHARGE通貨単位CD19 IS NOT NULL AND @粗利CHARGE通貨単位CD19 <> '') 
           BEGIN
             EXEC SP_AIT_GET_BAIKA_SURCHARGE @UPD売価管理NO,@粗利CHARGECD19,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
                SET @粗利CHARGE単価19        = @out_CHARGE単価
             END
           END

           IF    (@粗利CHARGECD20 IS NOT NULL AND @粗利CHARGECD20 <>'' ) AND  (@粗利CHARGE通貨単位CD20 IS NOT NULL AND @粗利CHARGE通貨単位CD20 <> '') 
           BEGIN
             EXEC SP_AIT_GET_BAIKA_SURCHARGE @UPD売価管理NO,@粗利CHARGECD20,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
                SET @粗利CHARGE単価20        = @out_CHARGE単価
             END
           END


        UPDATE T_粗利明細情報
           SET 担当者CD             = @粗利担当者CD             
              ,処理区分             = @粗利処理区分             
              ,貨物区分             = @粗利貨物区分             
              ,契約顧客区分         = @粗利契約顧客区分         
              ,請求先CD             = @粗利請求先CD             
              ,成約先状況1          = @粗利成約先状況1          
              ,成約先状況2          = @粗利成約先状況2          
              ,成約先状況3          = @粗利成約先状況3          
              ,成約先状況4          = @粗利成約先状況4          
              ,成約先状況5          = @粗利成約先状況5          
              ,成約先状況6          = @粗利成約先状況6          
              ,作業形態CD           = @粗利作業形態CD           
              ,荷主CD               = @粗利荷主CD               
              ,契約期間開始日       = @粗利契約期間開始日       
              ,契約期間終了日       = @粗利契約期間終了日       
              ,発地CD               = @粗利発地CD               
              ,船社CD               = @粗利船社CD               
              ,ルートCD             = @粗利ルートCD             
              ,着地CD               = @粗利着地CD               
              ,請求項目CD           = @粗利請求項目CD           
              ,請求項目通貨CD       = @粗利請求項目通貨CD       
              ,請求項目単位CD       = @粗利請求項目単位CD       
              ,請求項目単価         = @粗利請求項目単価         
              ,備考                 = @粗利備考                 
              ,運送形態CD           = @粗利運送形態CD           
              ,発地2CD              = @粗利発地2CD              
              ,発地2住所            = @粗利発地2住所            
              ,着地2CD              = @粗利着地2CD              
              ,着地2住所            = @粗利着地2住所            
              ,CHARGECD1            = @粗利CHARGECD1            
              ,CHARGE通貨単位CD1    = @粗利CHARGE通貨単位CD1    
              ,CHARGE単位CD1        = @粗利CHARGE単位CD1        
              ,CHARGE単価1          = @粗利CHARGE単価1          
              ,CHARGECD2            = @粗利CHARGECD2            
              ,CHARGE通貨単位CD2    = @粗利CHARGE通貨単位CD2    
              ,CHARGE単位CD2        = @粗利CHARGE単位CD2        
              ,CHARGE単価2          = @粗利CHARGE単価2          
              ,CHARGECD3            = @粗利CHARGECD3            
              ,CHARGE通貨単位CD3    = @粗利CHARGE通貨単位CD3    
              ,CHARGE単位CD3        = @粗利CHARGE単位CD3        
              ,CHARGE単価3          = @粗利CHARGE単価3          
              ,CHARGECD4            = @粗利CHARGECD4            
              ,CHARGE通貨単位CD4    = @粗利CHARGE通貨単位CD4    
              ,CHARGE単位CD4        = @粗利CHARGE単位CD4        
              ,CHARGE単価4          = @粗利CHARGE単価4          
              ,CHARGECD5            = @粗利CHARGECD5            
              ,CHARGE通貨単位CD5    = @粗利CHARGE通貨単位CD5    
              ,CHARGE単位CD5        = @粗利CHARGE単位CD5        
              ,CHARGE単価5          = @粗利CHARGE単価5          
              ,CHARGECD6            = @粗利CHARGECD6            
              ,CHARGE通貨単位CD6    = @粗利CHARGE通貨単位CD6    
              ,CHARGE単位CD6        = @粗利CHARGE単位CD6        
              ,CHARGE単価6          = @粗利CHARGE単価6          
              ,CHARGECD7            = @粗利CHARGECD7            
              ,CHARGE通貨単位CD7    = @粗利CHARGE通貨単位CD7    
              ,CHARGE単位CD7        = @粗利CHARGE単位CD7        
              ,CHARGE単価7          = @粗利CHARGE単価7          
              ,CHARGECD8            = @粗利CHARGECD8            
              ,CHARGE通貨単位CD8    = @粗利CHARGE通貨単位CD8    
              ,CHARGE単位CD8        = @粗利CHARGE単位CD8        
              ,CHARGE単価8          = @粗利CHARGE単価8          
              ,CHARGECD9            = @粗利CHARGECD9            
              ,CHARGE通貨単位CD9    = @粗利CHARGE通貨単位CD9    
              ,CHARGE単位CD9        = @粗利CHARGE単位CD9        
              ,CHARGE単価9          = @粗利CHARGE単価9          
              ,CHARGECD10           = @粗利CHARGECD10           
              ,CHARGE通貨単位CD10   = @粗利CHARGE通貨単位CD10   
              ,CHARGE単位CD10       = @粗利CHARGE単位CD10       
              ,CHARGE単価10         = @粗利CHARGE単価10         
              ,CHARGECD11           = @粗利CHARGECD11           
              ,CHARGE通貨単位CD11   = @粗利CHARGE通貨単位CD11   
              ,CHARGE単位CD11       = @粗利CHARGE単位CD11       
              ,CHARGE単価11         = @粗利CHARGE単価11         
              ,CHARGECD12           = @粗利CHARGECD12           
              ,CHARGE通貨単位CD12   = @粗利CHARGE通貨単位CD12   
              ,CHARGE単位CD12       = @粗利CHARGE単位CD12       
              ,CHARGE単価12         = @粗利CHARGE単価12         
              ,CHARGECD13           = @粗利CHARGECD13           
              ,CHARGE通貨単位CD13   = @粗利CHARGE通貨単位CD13   
              ,CHARGE単位CD13       = @粗利CHARGE単位CD13       
              ,CHARGE単価13         = @粗利CHARGE単価13         
              ,CHARGECD14           = @粗利CHARGECD14           
              ,CHARGE通貨単位CD14   = @粗利CHARGE通貨単位CD14   
              ,CHARGE単位CD14       = @粗利CHARGE単位CD14       
              ,CHARGE単価14         = @粗利CHARGE単価14         
              ,CHARGECD15           = @粗利CHARGECD15           
              ,CHARGE通貨単位CD15   = @粗利CHARGE通貨単位CD15   
              ,CHARGE単位CD15       = @粗利CHARGE単位CD15       
              ,CHARGE単価15         = @粗利CHARGE単価15         
              ,CHARGECD16           = @粗利CHARGECD16           
              ,CHARGE通貨単位CD16   = @粗利CHARGE通貨単位CD16   
              ,CHARGE単位CD16       = @粗利CHARGE単位CD16       
              ,CHARGE単価16         = @粗利CHARGE単価16         
              ,CHARGECD17           = @粗利CHARGECD17           
              ,CHARGE通貨単位CD17   = @粗利CHARGE通貨単位CD17   
              ,CHARGE単位CD17       = @粗利CHARGE単位CD17       
              ,CHARGE単価17         = @粗利CHARGE単価17         
              ,CHARGECD18           = @粗利CHARGECD18           
              ,CHARGE通貨単位CD18   = @粗利CHARGE通貨単位CD18   
              ,CHARGE単位CD18       = @粗利CHARGE単位CD18       
              ,CHARGE単価18         = @粗利CHARGE単価18         
              ,CHARGECD19           = @粗利CHARGECD19           
              ,CHARGE通貨単位CD19   = @粗利CHARGE通貨単位CD19   
              ,CHARGE単位CD19       = @粗利CHARGE単位CD19       
              ,CHARGE単価19         = @粗利CHARGE単価19         
              ,CHARGECD20           = @粗利CHARGECD20           
              ,CHARGE通貨単位CD20   = @粗利CHARGE通貨単位CD20   
              ,CHARGE単位CD20       = @粗利CHARGE単位CD20       
              ,CHARGE単価20         = @粗利CHARGE単価20         
              ,TTS通貨CD            = @粗利TTS通貨CD            
              ,TTS単価              = @粗利TTS単価              
              ,BASEFREIGHT通貨CD    = @粗利BASEFREIGHT通貨CD    
              ,BASEFREIGHT単価      = @粗利BASEFREIGHT単価      
              ,GRI通貨CD            = @粗利GRI通貨CD            
              ,GRI単価              = @粗利GRI単価              
              ,FREETIME             = @粗利FREETIME             
              ,FREETIME備考         = @粗利FREETIME備考         
              ,合計概算             = @粗利合計概算             
              ,粗利                 = @粗利粗利                 
              ,粗利率               = @粗利粗利率               
              ,サーチャージ改定日   = @粗利サーチャージ改定日   
              ,D_O_CHARGECD         = @粗利D_O_CHARGECD         
              ,D_O_CHARGE通貨単位CD = @粗利D_O_CHARGE通貨単位CD 
              ,D_O_CHARGE単位CD     = @粗利D_O_CHARGE単位CD     
              ,D_O_CHARGE単価       = @粗利D_O_CHARGE単価       
              ,連携状態FLG          = @粗利連携状態FLG          
              ,BAY連携最終更新日時  = @粗利BAY連携最終更新日時  
              ,FGC_Creator          = @粗利FGC_Creator          
              ,FGC_CreateDate       = @粗利FGC_CreateDate       
              ,FGC_LastModifier     = @粗利FGC_LastModifier     
              ,FGC_LastModifyDate   = @粗利FGC_LastModifyDate   
        WHERE 処理日     = @粗利処理日
          AND 見積NO     = @粗利見積NO
          AND 管理NO     = @粗利管理NO
          AND 成約NO     = @粗利成約NO
          AND 成約NO枝番 = @粗利成約NO枝番
          AND 成約NO行   = @粗利成約NO行

      END -- Ifの終了


      FETCH NEXT FROM curBaika
        INTO @粗利処理日
            ,@粗利見積NO
            ,@粗利管理NO
            ,@粗利担当者CD
            ,@粗利処理区分
            ,@粗利成約NO
            ,@粗利成約NO枝番
            ,@粗利成約NO行
            ,@粗利貨物区分
            ,@粗利契約顧客区分
            ,@粗利請求先CD
            ,@粗利成約先状況1
            ,@粗利成約先状況2
            ,@粗利成約先状況3
            ,@粗利成約先状況4
            ,@粗利成約先状況5
            ,@粗利成約先状況6
            ,@粗利作業形態CD
            ,@粗利荷主CD
            ,@粗利契約期間開始日
            ,@粗利契約期間終了日
            ,@粗利発地CD
            ,@粗利船社CD
            ,@粗利ルートCD
            ,@粗利着地CD
            ,@粗利請求項目CD
            ,@粗利請求項目通貨CD
            ,@粗利請求項目単位CD
            ,@粗利請求項目単価
            ,@粗利備考
            ,@粗利運送形態CD
            ,@粗利発地2CD
            ,@粗利発地2住所
            ,@粗利着地2CD
            ,@粗利着地2住所
            ,@粗利CHARGECD1
            ,@粗利CHARGE通貨単位CD1
            ,@粗利CHARGE単位CD1
            ,@粗利CHARGE単価1
            ,@粗利CHARGECD2
            ,@粗利CHARGE通貨単位CD2 
            ,@粗利CHARGE単位CD2     
            ,@粗利CHARGE単価2       
            ,@粗利CHARGECD3         
            ,@粗利CHARGE通貨単位CD3 
            ,@粗利CHARGE単位CD3     
            ,@粗利CHARGE単価3       
            ,@粗利CHARGECD4         
            ,@粗利CHARGE通貨単位CD4 
            ,@粗利CHARGE単位CD4     
            ,@粗利CHARGE単価4       
            ,@粗利CHARGECD5         
            ,@粗利CHARGE通貨単位CD5 
            ,@粗利CHARGE単位CD5     
            ,@粗利CHARGE単価5       
            ,@粗利CHARGECD6         
            ,@粗利CHARGE通貨単位CD6 
            ,@粗利CHARGE単位CD6     
            ,@粗利CHARGE単価6       
            ,@粗利CHARGECD7         
            ,@粗利CHARGE通貨単位CD7 
            ,@粗利CHARGE単位CD7     
            ,@粗利CHARGE単価7       
            ,@粗利CHARGECD8         
            ,@粗利CHARGE通貨単位CD8 
            ,@粗利CHARGE単位CD8     
            ,@粗利CHARGE単価8       
            ,@粗利CHARGECD9         
            ,@粗利CHARGE通貨単位CD9 
            ,@粗利CHARGE単位CD9     
            ,@粗利CHARGE単価9       
            ,@粗利CHARGECD10        
            ,@粗利CHARGE通貨単位CD10 
            ,@粗利CHARGE単位CD10     
            ,@粗利CHARGE単価10       
            ,@粗利CHARGECD11         
            ,@粗利CHARGE通貨単位CD11 
            ,@粗利CHARGE単位CD11     
            ,@粗利CHARGE単価11       
            ,@粗利CHARGECD12         
            ,@粗利CHARGE通貨単位CD12 
            ,@粗利CHARGE単位CD12     
            ,@粗利CHARGE単価12       
            ,@粗利CHARGECD13         
            ,@粗利CHARGE通貨単位CD13 
            ,@粗利CHARGE単位CD13     
            ,@粗利CHARGE単価13       
            ,@粗利CHARGECD14         
            ,@粗利CHARGE通貨単位CD14 
            ,@粗利CHARGE単位CD14     
            ,@粗利CHARGE単価14       
            ,@粗利CHARGECD15         
            ,@粗利CHARGE通貨単位CD15 
            ,@粗利CHARGE単位CD15     
            ,@粗利CHARGE単価15       
            ,@粗利CHARGECD16         
            ,@粗利CHARGE通貨単位CD16 
            ,@粗利CHARGE単位CD16     
            ,@粗利CHARGE単価16       
            ,@粗利CHARGECD17         
            ,@粗利CHARGE通貨単位CD17 
            ,@粗利CHARGE単位CD17     
            ,@粗利CHARGE単価17       
            ,@粗利CHARGECD18         
            ,@粗利CHARGE通貨単位CD18 
            ,@粗利CHARGE単位CD18     
            ,@粗利CHARGE単価18       
            ,@粗利CHARGECD19         
            ,@粗利CHARGE通貨単位CD19 
            ,@粗利CHARGE単位CD19     
            ,@粗利CHARGE単価19       
            ,@粗利CHARGECD20         
            ,@粗利CHARGE通貨単位CD20 
            ,@粗利CHARGE単位CD20     
            ,@粗利CHARGE単価20       
            ,@粗利TTS通貨CD          
            ,@粗利TTS単価            
            ,@粗利BASEFREIGHT通貨CD  
            ,@粗利BASEFREIGHT単価    
            ,@粗利GRI通貨CD          
            ,@粗利GRI単価            
            ,@粗利FREETIME           
            ,@粗利FREETIME備考       
            ,@粗利合計概算           
            ,@粗利粗利               
            ,@粗利粗利率             
            ,@粗利サーチャージ改定日 
            ,@粗利D_O_CHARGECD       
            ,@粗利D_O_CHARGE通貨単位CD
            ,@粗利D_O_CHARGE単位CD
            ,@粗利D_O_CHARGE単価
            ,@粗利連携状態FLG
            ,@粗利BAY連携最終更新日時
            ,@粗利FGC_Creator
            ,@粗利FGC_CreateDate
            ,@粗利FGC_LastModifier
            ,@粗利FGC_LastModifyDate

    END
    CLOSE curBaika;
    DEALLOCATE curBaika;



   --④粗利再計算処理

	-- カーソル宣言 
    DECLARE curSaikeisan CURSOR
      LOCAL FAST_FORWARD 
    FOR
      SELECT 
             処理日 
            ,見積NO
            ,管理NO
            ,成約NO
            ,成約NO枝番
            ,成約NO行
            ,請求項目CD
            ,請求項目通貨CD
            ,請求項目単位CD
            ,請求項目単価
            ,CHARGE通貨単位CD1
            ,CHARGE単価1
            ,CHARGE通貨単位CD2
            ,CHARGE単価2
            ,CHARGE通貨単位CD3
            ,CHARGE単価3
            ,CHARGE通貨単位CD4
            ,CHARGE単価4
            ,CHARGE通貨単位CD5
            ,CHARGE単価5
            ,CHARGE通貨単位CD6
            ,CHARGE単価6
            ,CHARGE通貨単位CD7
            ,CHARGE単価7
            ,CHARGE通貨単位CD8
            ,CHARGE単価8
            ,CHARGE通貨単位CD9
            ,CHARGE単価9
            ,CHARGE通貨単位CD10
            ,CHARGE単価10
            ,CHARGE通貨単位CD11
            ,CHARGE単価11
            ,CHARGE通貨単位CD12
            ,CHARGE単価12
            ,CHARGE通貨単位CD13
            ,CHARGE単価13
            ,CHARGE通貨単位CD14
            ,CHARGE単価14
            ,CHARGE通貨単位CD15
            ,CHARGE単価15
            ,CHARGE通貨単位CD16
            ,CHARGE単価16
            ,CHARGE通貨単位CD17
            ,CHARGE単価17
            ,CHARGE通貨単位CD18
            ,CHARGE単価18
            ,CHARGE通貨単位CD19
            ,CHARGE単価19
            ,CHARGE通貨単位CD20
            ,CHARGE単価20
            ,TTS通貨CD
            ,TTS単価
            ,BASEFREIGHT通貨CD
            ,BASEFREIGHT単価
            ,GRI通貨CD
            ,GRI単価
            ,D_O_CHARGE通貨単位CD 
            ,D_O_CHARGE単価
		--　仕入金額の計算方法変更➁ 2025.05.08　▽
			,CHARGECD1
			,CHARGECD2
			,CHARGECD3
			,CHARGECD4
			,CHARGECD5
			,CHARGECD6
			,CHARGECD7
			,CHARGECD8
			,CHARGECD9
			,CHARGECD10
			,CHARGECD11
			,CHARGECD12
			,CHARGECD13
			,CHARGECD14
			,CHARGECD15
			,CHARGECD16
			,CHARGECD17
			,CHARGECD18
			,CHARGECD19
			,CHARGECD20
		--　仕入金額の計算方法変更➁ 2025.05.08　△
       FROM T_粗利明細情報
      WHERE 処理日 = @処理日
   ORDER BY  成約NO
            ,成約NO枝番
            ,成約NO行

      -- カーソルオープン
    OPEN curSaikeisan;
    -- 先頭レコード読み込み
    FETCH NEXT FROM curSaikeisan
     INTO @粗利処理日
         ,@粗利見積NO              
         ,@粗利管理NO              
         ,@粗利成約NO              
         ,@粗利成約NO枝番          
         ,@粗利成約NO行            
         ,@粗利請求項目CD          
         ,@粗利請求項目通貨CD      
         ,@粗利請求項目単位CD      
         ,@粗利請求項目単価        
         ,@粗利CHARGE通貨単位CD1   
         ,@粗利CHARGE単価1         
         ,@粗利CHARGE通貨単位CD2   
         ,@粗利CHARGE単価2         
         ,@粗利CHARGE通貨単位CD3   
         ,@粗利CHARGE単価3         
         ,@粗利CHARGE通貨単位CD4   
         ,@粗利CHARGE単価4         
         ,@粗利CHARGE通貨単位CD5   
         ,@粗利CHARGE単価5         
         ,@粗利CHARGE通貨単位CD6   
         ,@粗利CHARGE単価6         
         ,@粗利CHARGE通貨単位CD7   
         ,@粗利CHARGE単価7         
         ,@粗利CHARGE通貨単位CD8   
         ,@粗利CHARGE単価8         
         ,@粗利CHARGE通貨単位CD9   
         ,@粗利CHARGE単価9         
         ,@粗利CHARGE通貨単位CD10  
         ,@粗利CHARGE単価10        
         ,@粗利CHARGE通貨単位CD11  
         ,@粗利CHARGE単価11        
         ,@粗利CHARGE通貨単位CD12  
         ,@粗利CHARGE単価12        
         ,@粗利CHARGE通貨単位CD13  
         ,@粗利CHARGE単価13        
         ,@粗利CHARGE通貨単位CD14  
         ,@粗利CHARGE単価14        
         ,@粗利CHARGE通貨単位CD15  
         ,@粗利CHARGE単価15        
         ,@粗利CHARGE通貨単位CD16  
         ,@粗利CHARGE単価16        
         ,@粗利CHARGE通貨単位CD17  
         ,@粗利CHARGE単価17        
         ,@粗利CHARGE通貨単位CD18  
         ,@粗利CHARGE単価18        
         ,@粗利CHARGE通貨単位CD19  
         ,@粗利CHARGE単価19        
         ,@粗利CHARGE通貨単位CD20  
         ,@粗利CHARGE単価20        
         ,@粗利TTS通貨CD           
         ,@粗利TTS単価             
         ,@粗利BASEFREIGHT通貨CD   
         ,@粗利BASEFREIGHT単価     
         ,@粗利GRI通貨CD           
         ,@粗利GRI単価             
         ,@粗利D_O_CHARGE通貨単位CD
         ,@粗利D_O_CHARGE単価
		--　仕入金額の計算方法変更③ 2025.05.08　▽
         ,@粗利CHARGECD1
         ,@粗利CHARGECD2
         ,@粗利CHARGECD3
	     ,@粗利CHARGECD4
         ,@粗利CHARGECD5
         ,@粗利CHARGECD6
         ,@粗利CHARGECD7
         ,@粗利CHARGECD8
         ,@粗利CHARGECD9
         ,@粗利CHARGECD10
         ,@粗利CHARGECD11
         ,@粗利CHARGECD12
         ,@粗利CHARGECD13
         ,@粗利CHARGECD14
         ,@粗利CHARGECD15
         ,@粗利CHARGECD16
         ,@粗利CHARGECD17
         ,@粗利CHARGECD18
         ,@粗利CHARGECD19
         ,@粗利CHARGECD20
		--　仕入金額の計算方法変更③ 2025.05.08　△
		 ;

    WHILE @@FETCH_STATUS = 0
      BEGIN
        SET @JPY_サーチャージ合計 = IIF(@粗利CHARGE通貨単位CD1 = 'JPY', @粗利CHARGE単価1, 0)
                    + IIF(@粗利CHARGE通貨単位CD2  = 'JPY', @粗利CHARGE単価2, 0)
                    + IIF(@粗利CHARGE通貨単位CD3  = 'JPY', @粗利CHARGE単価3, 0)
                    + IIF(@粗利CHARGE通貨単位CD4  = 'JPY', @粗利CHARGE単価4, 0)
                    + IIF(@粗利CHARGE通貨単位CD5  = 'JPY', @粗利CHARGE単価5, 0)
                    + IIF(@粗利CHARGE通貨単位CD6  = 'JPY', @粗利CHARGE単価6, 0)
                    + IIF(@粗利CHARGE通貨単位CD7  = 'JPY', @粗利CHARGE単価7, 0)
                    + IIF(@粗利CHARGE通貨単位CD8  = 'JPY', @粗利CHARGE単価8, 0)
                    + IIF(@粗利CHARGE通貨単位CD9  = 'JPY', @粗利CHARGE単価9, 0)
                    + IIF(@粗利CHARGE通貨単位CD10 = 'JPY', @粗利CHARGE単価10, 0)
                    + IIF(@粗利CHARGE通貨単位CD11 = 'JPY', @粗利CHARGE単価11, 0)
                    + IIF(@粗利CHARGE通貨単位CD12 = 'JPY', @粗利CHARGE単価12, 0)
                    + IIF(@粗利CHARGE通貨単位CD13 = 'JPY', @粗利CHARGE単価13, 0)
                    + IIF(@粗利CHARGE通貨単位CD14 = 'JPY', @粗利CHARGE単価14, 0)
                    + IIF(@粗利CHARGE通貨単位CD15 = 'JPY', @粗利CHARGE単価15, 0)
                    + IIF(@粗利CHARGE通貨単位CD16 = 'JPY', @粗利CHARGE単価16, 0)
                    + IIF(@粗利CHARGE通貨単位CD17 = 'JPY', @粗利CHARGE単価17, 0)
                    + IIF(@粗利CHARGE通貨単位CD18 = 'JPY', @粗利CHARGE単価18, 0)
                    + IIF(@粗利CHARGE通貨単位CD19 = 'JPY', @粗利CHARGE単価19, 0)
                    + IIF(@粗利CHARGE通貨単位CD20 = 'JPY', @粗利CHARGE単価20, 0)
                    + IIF(@粗利D_O_CHARGE通貨単位CD = 'JPY', @粗利D_O_CHARGE単価, 0);

        SET @USD_サーチャージ合計 = IIF(@粗利CHARGE通貨単位CD1 = 'USD', @粗利CHARGE単価1, 0)
                    + IIF(@粗利CHARGE通貨単位CD2  = 'USD', @粗利CHARGE単価2, 0)
                    + IIF(@粗利CHARGE通貨単位CD3  = 'USD', @粗利CHARGE単価3, 0)
                    + IIF(@粗利CHARGE通貨単位CD4  = 'USD', @粗利CHARGE単価4, 0)
                    + IIF(@粗利CHARGE通貨単位CD5  = 'USD', @粗利CHARGE単価5, 0)
                    + IIF(@粗利CHARGE通貨単位CD6  = 'USD', @粗利CHARGE単価6, 0)
                    + IIF(@粗利CHARGE通貨単位CD7  = 'USD', @粗利CHARGE単価7, 0)
                    + IIF(@粗利CHARGE通貨単位CD8  = 'USD', @粗利CHARGE単価8, 0)
                    + IIF(@粗利CHARGE通貨単位CD9  = 'USD', @粗利CHARGE単価9, 0)
                    + IIF(@粗利CHARGE通貨単位CD10 = 'USD', @粗利CHARGE単価10, 0)
                    + IIF(@粗利CHARGE通貨単位CD11 = 'USD', @粗利CHARGE単価11, 0)
                    + IIF(@粗利CHARGE通貨単位CD12 = 'USD', @粗利CHARGE単価12, 0)
                    + IIF(@粗利CHARGE通貨単位CD13 = 'USD', @粗利CHARGE単価13, 0)
                    + IIF(@粗利CHARGE通貨単位CD14 = 'USD', @粗利CHARGE単価14, 0)
                    + IIF(@粗利CHARGE通貨単位CD15 = 'USD', @粗利CHARGE単価15, 0)
                    + IIF(@粗利CHARGE通貨単位CD16 = 'USD', @粗利CHARGE単価16, 0)
                    + IIF(@粗利CHARGE通貨単位CD17 = 'USD', @粗利CHARGE単価17, 0)
                    + IIF(@粗利CHARGE通貨単位CD18 = 'USD', @粗利CHARGE単価18, 0)
                    + IIF(@粗利CHARGE通貨単位CD19 = 'USD', @粗利CHARGE単価19, 0)
                    + IIF(@粗利CHARGE通貨単位CD20 = 'USD', @粗利CHARGE単価20, 0)
                    + IIF(@粗利D_O_CHARGE通貨単位CD = 'USD', @粗利D_O_CHARGE単価, 0);

/*
        EXECUTE [loopback].[TESTSYSTEM].[dbo].[P_INS_T_SYSTEM_LOG] 1 ,'売上JPY_サーチャージ合計'  ,'' ,''
        EXECUTE [loopback].[TESTSYSTEM].[dbo].[P_INS_T_SYSTEM_LOG] 1 , @JPY_サーチャージ合計  ,'' ,''
        EXECUTE [loopback].[TESTSYSTEM].[dbo].[P_INS_T_SYSTEM_LOG] 1 ,'売上USD_サーチャージ合計'  ,'' ,''
        EXECUTE [loopback].[TESTSYSTEM].[dbo].[P_INS_T_SYSTEM_LOG] 1 , @USD_サーチャージ合計  ,'' ,''
*/
        SET @売上合計概算=@JPY_サーチャージ合計 + (@USD_サーチャージ合計 * @粗利TTS単価) + IIF(@粗利請求項目通貨CD = 'JPY', @粗利請求項目単価 , @粗利請求項目単価  * @粗利TTS単価);
/*
        EXECUTE [loopback].[TESTSYSTEM].[dbo].[P_INS_T_SYSTEM_LOG] 1 ,'@売上合計概算'  ,'' ,''
        EXECUTE [loopback].[TESTSYSTEM].[dbo].[P_INS_T_SYSTEM_LOG] 1 , @売上合計概算  ,'' ,''
*/


--　仕入金額の計算方法変更④ 2025.05.08　▼

/*        --仕入金額取得処理
        SELECT @RECCNT = COUNT(*)
         FROM T_仕入情報
        WHERE 管理NO = @粗利管理NO;

        IF @RECCNT = 0 --仕入無し時を一応考慮 
          BEGIN
           SET @仕入合計概算 = 0
          END
        ELSE
          BEGIN
            SELECT 
                   @原価項目通貨CD = 原価項目通貨CD
                  ,@原価項目単価   = 原価項目単価
                  ,@JPY_サーチャージ合計 =
                      IIF([DOCFEE通貨CD]    = 'JPY',[DOCFEE単価], 0)
                    + IIF([DOCFEE※通貨CD]  = 'JPY',[DOCFEE※単価], 0)
                    + IIF([THC通貨CD]       = 'JPY',[THC単価], 0)
                    + IIF([LSS通貨CD]       = 'JPY',[LSS単価], 0)
                    + IIF([FAF通貨CD]       = 'JPY',[FAF単価], 0)
                    + IIF([YAS通貨CD]       = 'JPY',[YAS単価], 0)
                    + IIF([EBS通貨CD]       = 'JPY',[EBS単価], 0)
                    + IIF([CIC通貨CD]       = 'JPY',[CIC単価], 0)
                    + IIF([EMC通貨CD]       = 'JPY',[EMC単価], 0)
                    + IIF([PCS通貨CD]       = 'JPY',[PCS単価], 0)
                    + IIF([OBS通貨CD]       = 'JPY',[OBS単価], 0)
                    + IIF([PSF通貨CD]       = 'JPY',[PSF単価], 0)
                    + IIF([PSS通貨CD]       = 'JPY',[PSS単価], 0)
                    + IIF([SEALFEE通貨CD]   = 'JPY',[SEALFEE単価], 0)
                    + IIF([CML通貨CD]       = 'JPY',[CML単価], 0)
                    + IIF([AMS通貨CD]       = 'JPY',[AMS単価], 0)
                    + IIF([EFF通貨CD]       = 'JPY',[EFF単価], 0)
                    + IIF([CAF通貨CD]       = 'JPY',[CAF単価], 0)
                    + IIF([CRC通貨CD]       = 'JPY',[CRC単価], 0)
                    + IIF([T_S通貨CD]       = 'JPY',[T_S単価], 0)
                    + IIF([ADDITIONAL通貨CD]= 'JPY',[ADDITIONAL単価], 0)
                    + IIF([HDS通貨CD]       = 'JPY',[HDS単価], 0)
                    + IIF([D_O交換費用※通貨CD]= 'JPY',[D_O交換費用※単価], 0)
                    + IIF([D_OFEE※通貨CD]  = 'JPY',[D_OFEE※単価], 0)
                    + IIF([CFSCHG通貨CD]    = 'JPY',[CFSCHG単価], 0)
                    + IIF([DRS通貨CD]       = 'JPY',[DRS単価], 0)
                    + IIF([HDC通貨CD]       = 'JPY',[HDC単価], 0)
                    + IIF([搬出料通貨CD]    = 'JPY',[搬出料単価], 0)
                    + IIF([EMC※通貨CD]     = 'JPY',[EMC※単価], 0)
                    + IIF([FAF_YAS_EBS通貨CD] = 'JPY',[FAF_YAS_EBS単価], 0)
                    + IIF([SPCG通貨CD]       = 'JPY',[SPCG単価], 0)
                    + IIF([予備4通貨CD]       = 'JPY',[予備4単価], 0)
                    + IIF([予備5通貨CD]       = 'JPY',[予備5単価], 0)
                    + IIF([予備6通貨CD]       = 'JPY',[予備6単価], 0)
                    + IIF([予備7通貨CD]       = 'JPY',[予備7単価], 0)
                    + IIF([予備8通貨CD]       = 'JPY',[予備8単価], 0)
                    + IIF([予備9通貨CD]       = 'JPY',[予備9単価], 0)
                    + IIF([予備10通貨CD]      = 'JPY',[予備10単価], 0)
                    + IIF([予備11通貨CD]      = 'JPY',[予備11単価], 0) 
                  , @USD_サーチャージ合計 =
                      IIF([DOCFEE通貨CD]    = 'USD',[DOCFEE単価], 0)
                    + IIF([DOCFEE※通貨CD]  = 'USD',[DOCFEE※単価], 0)
                    + IIF([THC通貨CD]       = 'USD',[THC単価], 0)
                    + IIF([LSS通貨CD]       = 'USD',[LSS単価], 0)
                    + IIF([FAF通貨CD]       = 'USD',[FAF単価], 0)
                    + IIF([YAS通貨CD]       = 'USD',[YAS単価], 0)
                    + IIF([EBS通貨CD]       = 'USD',[EBS単価], 0)
                    + IIF([CIC通貨CD]       = 'USD',[CIC単価], 0)
                    + IIF([EMC通貨CD]       = 'USD',[EMC単価], 0)
                    + IIF([PCS通貨CD]       = 'USD',[PCS単価], 0)
                    + IIF([OBS通貨CD]       = 'USD',[OBS単価], 0)
                    + IIF([PSF通貨CD]       = 'USD',[PSF単価], 0)
                    + IIF([PSS通貨CD]       = 'USD',[PSS単価], 0)
                    + IIF([SEALFEE通貨CD]   = 'USD',[SEALFEE単価], 0)
                    + IIF([CML通貨CD]       = 'USD',[CML単価], 0)
                    + IIF([AMS通貨CD]       = 'USD',[AMS単価], 0)
                    + IIF([EFF通貨CD]       = 'USD',[EFF単価], 0)
                    + IIF([CAF通貨CD]       = 'USD',[CAF単価], 0)
                    + IIF([CRC通貨CD]       = 'USD',[CRC単価], 0)
                    + IIF([T_S通貨CD]       = 'USD',[T_S単価], 0)
                    + IIF([ADDITIONAL通貨CD]= 'USD',[ADDITIONAL単価], 0)
                    + IIF([HDS通貨CD]       = 'USD',[HDS単価], 0)
                    + IIF([D_O交換費用※通貨CD]= 'USD',[D_O交換費用※単価], 0)
                    + IIF([D_OFEE※通貨CD]  = 'USD',[D_OFEE※単価], 0)
                    + IIF([CFSCHG通貨CD]    = 'USD',[CFSCHG単価], 0)
                    + IIF([DRS通貨CD]       = 'USD',[DRS単価], 0)
                    + IIF([HDC通貨CD]       = 'USD',[HDC単価], 0)
                    + IIF([搬出料通貨CD]    = 'USD',[搬出料単価], 0)
                    + IIF([EMC※通貨CD]     = 'USD',[EMC※単価], 0)
                    + IIF([FAF_YAS_EBS通貨CD] = 'USD',[FAF_YAS_EBS単価], 0)
                    + IIF([SPCG通貨CD]       = 'USD',[SPCG単価], 0)
                    + IIF([予備4通貨CD]       = 'USD',[予備4単価], 0)
                    + IIF([予備5通貨CD]       = 'USD',[予備5単価], 0)
                    + IIF([予備6通貨CD]       = 'USD',[予備6単価], 0)
                    + IIF([予備7通貨CD]       = 'USD',[予備7単価], 0)
                    + IIF([予備8通貨CD]       = 'USD',[予備8単価], 0)
                    + IIF([予備9通貨CD]       = 'USD',[予備9単価], 0)
                    + IIF([予備10通貨CD]      = 'USD',[予備10単価], 0)
                    + IIF([予備11通貨CD]      = 'USD',[予備11単価], 0) 
           FROM T_仕入情報
          WHERE 管理NO = @粗利管理NO;

            SET @仕入合計概算=@JPY_サーチャージ合計 + (@USD_サーチャージ合計 * @粗利TTS単価) + IIF(@原価項目通貨CD = 'JPY', @原価項目単価, @原価項目単価 * @粗利TTS単価);

          END --ELSE

*/

		--最新仕入取得と同じ仕様にする。原価項目は「T_仕入SB連携情報」から
       IF @粗利管理NO IS NOT NULL

            SELECT 
                   @原価項目通貨CD = 原価項目通貨CD
                  ,@原価項目単価   = 原価項目単価
           FROM T_仕入SB連携情報
          WHERE 管理NO = @粗利管理NO;

           --ストアド呼ぶ（変数初期化）
               SET @粗利CHARGE通貨単位CD1    = NULL
               SET @粗利CHARGE単価1          = NULL
               SET @粗利CHARGE通貨単位CD2    = NULL
               SET @粗利CHARGE単価2          = NULL
               SET @粗利CHARGE通貨単位CD3    = NULL
               SET @粗利CHARGE単価3          = NULL
               SET @粗利CHARGE通貨単位CD4    = NULL
               SET @粗利CHARGE単価4          = NULL
               SET @粗利CHARGE通貨単位CD5    = NULL
               SET @粗利CHARGE単価5          = NULL
               SET @粗利CHARGE通貨単位CD6    = NULL
               SET @粗利CHARGE単価6          = NULL
               SET @粗利CHARGE通貨単位CD7    = NULL
               SET @粗利CHARGE単価7          = NULL
               SET @粗利CHARGE通貨単位CD8    = NULL
               SET @粗利CHARGE単価8          = NULL
               SET @粗利CHARGE通貨単位CD9    = NULL
               SET @粗利CHARGE単価9          = NULL
               SET @粗利CHARGE通貨単位CD10    = NULL
               SET @粗利CHARGE単価10          = NULL
               SET @粗利CHARGE通貨単位CD11    = NULL
               SET @粗利CHARGE単価11          = NULL
               SET @粗利CHARGE通貨単位CD12    = NULL
               SET @粗利CHARGE単価12          = NULL
               SET @粗利CHARGE通貨単位CD13    = NULL
               SET @粗利CHARGE単価13          = NULL
               SET @粗利CHARGE通貨単位CD14    = NULL
               SET @粗利CHARGE単価14          = NULL
               SET @粗利CHARGE通貨単位CD15    = NULL
               SET @粗利CHARGE単価15          = NULL
               SET @粗利CHARGE通貨単位CD16    = NULL
               SET @粗利CHARGE単価16          = NULL
               SET @粗利CHARGE通貨単位CD17    = NULL
               SET @粗利CHARGE単価17          = NULL
               SET @粗利CHARGE通貨単位CD18    = NULL
               SET @粗利CHARGE単価18          = NULL
               SET @粗利CHARGE通貨単位CD19    = NULL
               SET @粗利CHARGE単価19          = NULL
               SET @粗利CHARGE通貨単位CD20    = NULL
               SET @粗利CHARGE単価20          = NULL

           IF    (@粗利CHARGECD1 IS NOT NULL AND @粗利CHARGECD1 <>'' ) 
           BEGIN
             EXEC SP_AIT_GET_SIIRE_SURCHARGE @粗利管理NO,@粗利CHARGECD1,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL 
             BEGIN
               SET @粗利CHARGE通貨単位CD1    = @out_CHARGE通貨単位CD
               SET @粗利CHARGE単価1          = @out_CHARGE単価
             END
           END

           IF    (@粗利CHARGECD2 IS NOT NULL AND  @粗利CHARGECD2 <>'' )
           BEGIN
             EXEC SP_AIT_GET_SIIRE_SURCHARGE @粗利管理NO,@粗利CHARGECD2,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
               SET @粗利CHARGE通貨単位CD2    = @out_CHARGE通貨単位CD
               SET @粗利CHARGE単価2          = @out_CHARGE単価
             END
           END

           IF    (@粗利CHARGECD3 IS NOT NULL AND  @粗利CHARGECD3 <>'' )
           BEGIN
             EXEC SP_AIT_GET_SIIRE_SURCHARGE @粗利管理NO,@粗利CHARGECD3,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
               SET @粗利CHARGE通貨単位CD3    = @out_CHARGE通貨単位CD
               SET @粗利CHARGE単価3          = @out_CHARGE単価
             END
           END

           IF    (@粗利CHARGECD4 IS NOT NULL AND  @粗利CHARGECD4 <>'' )
           BEGIN
             EXEC SP_AIT_GET_SIIRE_SURCHARGE @粗利管理NO,@粗利CHARGECD4,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
               SET @粗利CHARGE通貨単位CD4    = @out_CHARGE通貨単位CD
               SET @粗利CHARGE単価4          = @out_CHARGE単価
             END
           END

           IF    (@粗利CHARGECD5 IS NOT NULL AND  @粗利CHARGECD5 <>'' )
           BEGIN
             EXEC SP_AIT_GET_SIIRE_SURCHARGE @粗利管理NO,@粗利CHARGECD5,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
               SET @粗利CHARGE通貨単位CD5    = @out_CHARGE通貨単位CD
               SET @粗利CHARGE単価5          = @out_CHARGE単価
             END
           END

           IF    (@粗利CHARGECD6 IS NOT NULL AND  @粗利CHARGECD6 <>'' )
           BEGIN
             EXEC SP_AIT_GET_SIIRE_SURCHARGE @粗利管理NO,@粗利CHARGECD6,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
               SET @粗利CHARGE通貨単位CD6    = @out_CHARGE通貨単位CD
               SET @粗利CHARGE単価6          = @out_CHARGE単価
             END
           END

           IF    (@粗利CHARGECD7 IS NOT NULL AND  @粗利CHARGECD7 <>'' )
           BEGIN
             EXEC SP_AIT_GET_SIIRE_SURCHARGE @粗利管理NO,@粗利CHARGECD7,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
               SET @粗利CHARGE通貨単位CD7    = @out_CHARGE通貨単位CD
               SET @粗利CHARGE単価7          = @out_CHARGE単価
             END
           END

           IF    (@粗利CHARGECD8 IS NOT NULL AND  @粗利CHARGECD8 <>'' )
           BEGIN
             EXEC SP_AIT_GET_SIIRE_SURCHARGE @粗利管理NO,@粗利CHARGECD8,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
               SET @粗利CHARGE通貨単位CD8    = @out_CHARGE通貨単位CD
               SET @粗利CHARGE単価8          = @out_CHARGE単価
             END
           END

           IF    (@粗利CHARGECD9 IS NOT NULL AND  @粗利CHARGECD9 <>'' )
           BEGIN
             EXEC SP_AIT_GET_SIIRE_SURCHARGE @粗利管理NO,@粗利CHARGECD9,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
               SET @粗利CHARGE通貨単位CD9    = @out_CHARGE通貨単位CD
               SET @粗利CHARGE単価9          = @out_CHARGE単価
             END
           END

           IF    (@粗利CHARGECD10 IS NOT NULL AND  @粗利CHARGECD10 <>'' )
           BEGIN
             EXEC SP_AIT_GET_SIIRE_SURCHARGE @粗利管理NO,@粗利CHARGECD10,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
               SET @粗利CHARGE通貨単位CD10    = @out_CHARGE通貨単位CD
               SET @粗利CHARGE単価10          = @out_CHARGE単価
             END
           END

           IF    (@粗利CHARGECD11 IS NOT NULL AND  @粗利CHARGECD11 <>'' )
           BEGIN
             EXEC SP_AIT_GET_SIIRE_SURCHARGE @粗利管理NO,@粗利CHARGECD11,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
               SET @粗利CHARGE通貨単位CD11    = @out_CHARGE通貨単位CD
               SET @粗利CHARGE単価11          = @out_CHARGE単価
             END
           END

           IF    (@粗利CHARGECD12 IS NOT NULL AND  @粗利CHARGECD12 <>'' )
           BEGIN
             EXEC SP_AIT_GET_SIIRE_SURCHARGE @粗利管理NO,@粗利CHARGECD12,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
               SET @粗利CHARGE通貨単位CD12    = @out_CHARGE通貨単位CD
               SET @粗利CHARGE単価12          = @out_CHARGE単価
             END
           END

           IF    (@粗利CHARGECD13 IS NOT NULL AND  @粗利CHARGECD13 <>'' )
           BEGIN
             EXEC SP_AIT_GET_SIIRE_SURCHARGE @粗利管理NO,@粗利CHARGECD13,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
               SET @粗利CHARGE通貨単位CD13    = @out_CHARGE通貨単位CD
               SET @粗利CHARGE単価13          = @out_CHARGE単価
             END
           END

           IF    (@粗利CHARGECD14 IS NOT NULL AND  @粗利CHARGECD14 <>'' )
           BEGIN
             EXEC SP_AIT_GET_SIIRE_SURCHARGE @粗利管理NO,@粗利CHARGECD14,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
               SET @粗利CHARGE通貨単位CD14    = @out_CHARGE通貨単位CD
               SET @粗利CHARGE単価14          = @out_CHARGE単価
             END
           END

           IF    (@粗利CHARGECD15 IS NOT NULL AND  @粗利CHARGECD15 <>'' )
           BEGIN
             EXEC SP_AIT_GET_SIIRE_SURCHARGE @粗利管理NO,@粗利CHARGECD15,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
               SET @粗利CHARGE通貨単位CD15    = @out_CHARGE通貨単位CD
               SET @粗利CHARGE単価15          = @out_CHARGE単価
             END
           END

           IF    (@粗利CHARGECD16 IS NOT NULL AND  @粗利CHARGECD16 <>'' )
           BEGIN
             EXEC SP_AIT_GET_SIIRE_SURCHARGE @粗利管理NO,@粗利CHARGECD16,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
               SET @粗利CHARGE通貨単位CD16    = @out_CHARGE通貨単位CD
               SET @粗利CHARGE単価16          = @out_CHARGE単価
             END
           END

           IF    (@粗利CHARGECD17 IS NOT NULL AND  @粗利CHARGECD17 <>'' )
           BEGIN
             EXEC SP_AIT_GET_SIIRE_SURCHARGE @粗利管理NO,@粗利CHARGECD17,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
               SET @粗利CHARGE通貨単位CD17    = @out_CHARGE通貨単位CD
               SET @粗利CHARGE単価17          = @out_CHARGE単価
             END
           END

           IF    (@粗利CHARGECD18 IS NOT NULL AND  @粗利CHARGECD18 <>'' )
           BEGIN
             EXEC SP_AIT_GET_SIIRE_SURCHARGE @粗利管理NO,@粗利CHARGECD18,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
               SET @粗利CHARGE通貨単位CD18    = @out_CHARGE通貨単位CD
               SET @粗利CHARGE単価18          = @out_CHARGE単価
             END
           END

           IF    (@粗利CHARGECD19 IS NOT NULL AND  @粗利CHARGECD19 <>'' )
           BEGIN
             EXEC SP_AIT_GET_SIIRE_SURCHARGE @粗利管理NO,@粗利CHARGECD19,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
               SET @粗利CHARGE通貨単位CD19    = @out_CHARGE通貨単位CD
               SET @粗利CHARGE単価19          = @out_CHARGE単価
             END
           END

           IF    (@粗利CHARGECD20 IS NOT NULL AND  @粗利CHARGECD20 <>'' )
           BEGIN
             EXEC SP_AIT_GET_SIIRE_SURCHARGE @粗利管理NO,@粗利CHARGECD20,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
               SET @粗利CHARGE通貨単位CD20    = @out_CHARGE通貨単位CD
               SET @粗利CHARGE単価20          = @out_CHARGE単価
             END
           END

        SET @JPY_サーチャージ合計 = IIF(@粗利CHARGE通貨単位CD1 = 'JPY', @粗利CHARGE単価1, 0)
                    + IIF(@粗利CHARGE通貨単位CD2  = 'JPY', @粗利CHARGE単価2, 0)
                    + IIF(@粗利CHARGE通貨単位CD3  = 'JPY', @粗利CHARGE単価3, 0)
                    + IIF(@粗利CHARGE通貨単位CD4  = 'JPY', @粗利CHARGE単価4, 0)
                    + IIF(@粗利CHARGE通貨単位CD5  = 'JPY', @粗利CHARGE単価5, 0)
                    + IIF(@粗利CHARGE通貨単位CD6  = 'JPY', @粗利CHARGE単価6, 0)
                    + IIF(@粗利CHARGE通貨単位CD7  = 'JPY', @粗利CHARGE単価7, 0)
                    + IIF(@粗利CHARGE通貨単位CD8  = 'JPY', @粗利CHARGE単価8, 0)
                    + IIF(@粗利CHARGE通貨単位CD9  = 'JPY', @粗利CHARGE単価9, 0)
                    + IIF(@粗利CHARGE通貨単位CD10 = 'JPY', @粗利CHARGE単価10, 0)
                    + IIF(@粗利CHARGE通貨単位CD11 = 'JPY', @粗利CHARGE単価11, 0)
                    + IIF(@粗利CHARGE通貨単位CD12 = 'JPY', @粗利CHARGE単価12, 0)
                    + IIF(@粗利CHARGE通貨単位CD13 = 'JPY', @粗利CHARGE単価13, 0)
                    + IIF(@粗利CHARGE通貨単位CD14 = 'JPY', @粗利CHARGE単価14, 0)
                    + IIF(@粗利CHARGE通貨単位CD15 = 'JPY', @粗利CHARGE単価15, 0)
                    + IIF(@粗利CHARGE通貨単位CD16 = 'JPY', @粗利CHARGE単価16, 0)
                    + IIF(@粗利CHARGE通貨単位CD17 = 'JPY', @粗利CHARGE単価17, 0)
                    + IIF(@粗利CHARGE通貨単位CD18 = 'JPY', @粗利CHARGE単価18, 0)
                    + IIF(@粗利CHARGE通貨単位CD19 = 'JPY', @粗利CHARGE単価19, 0)
                    + IIF(@粗利CHARGE通貨単位CD20 = 'JPY', @粗利CHARGE単価20, 0);

        SET @USD_サーチャージ合計 = IIF(@粗利CHARGE通貨単位CD1 = 'USD', @粗利CHARGE単価1, 0)
                    + IIF(@粗利CHARGE通貨単位CD2  = 'USD', @粗利CHARGE単価2, 0)
                    + IIF(@粗利CHARGE通貨単位CD3  = 'USD', @粗利CHARGE単価3, 0)
                    + IIF(@粗利CHARGE通貨単位CD4  = 'USD', @粗利CHARGE単価4, 0)
                    + IIF(@粗利CHARGE通貨単位CD5  = 'USD', @粗利CHARGE単価5, 0)
                    + IIF(@粗利CHARGE通貨単位CD6  = 'USD', @粗利CHARGE単価6, 0)
                    + IIF(@粗利CHARGE通貨単位CD7  = 'USD', @粗利CHARGE単価7, 0)
                    + IIF(@粗利CHARGE通貨単位CD8  = 'USD', @粗利CHARGE単価8, 0)
                    + IIF(@粗利CHARGE通貨単位CD9  = 'USD', @粗利CHARGE単価9, 0)
                    + IIF(@粗利CHARGE通貨単位CD10 = 'USD', @粗利CHARGE単価10, 0)
                    + IIF(@粗利CHARGE通貨単位CD11 = 'USD', @粗利CHARGE単価11, 0)
                    + IIF(@粗利CHARGE通貨単位CD12 = 'USD', @粗利CHARGE単価12, 0)
                    + IIF(@粗利CHARGE通貨単位CD13 = 'USD', @粗利CHARGE単価13, 0)
                    + IIF(@粗利CHARGE通貨単位CD14 = 'USD', @粗利CHARGE単価14, 0)
                    + IIF(@粗利CHARGE通貨単位CD15 = 'USD', @粗利CHARGE単価15, 0)
                    + IIF(@粗利CHARGE通貨単位CD16 = 'USD', @粗利CHARGE単価16, 0)
                    + IIF(@粗利CHARGE通貨単位CD17 = 'USD', @粗利CHARGE単価17, 0)
                    + IIF(@粗利CHARGE通貨単位CD18 = 'USD', @粗利CHARGE単価18, 0)
                    + IIF(@粗利CHARGE通貨単位CD19 = 'USD', @粗利CHARGE単価19, 0)
                    + IIF(@粗利CHARGE通貨単位CD20 = 'USD', @粗利CHARGE単価20, 0);

        SET @仕入合計概算=@JPY_サーチャージ合計 + (@USD_サーチャージ合計 * @粗利TTS単価) + IIF(@原価項目通貨CD = 'JPY', @原価項目単価, @原価項目単価 * @粗利TTS単価);

		--　仕入金額の計算方法変更④ 2025.05.08　△

--計算・更新処理
       UPDATE T_粗利明細情報
          SET  合計概算 = @売上合計概算
              ,粗利     = @売上合計概算-@仕入合計概算
              ,粗利率   = IIF(@売上合計概算 = 0,0,((@売上合計概算-@仕入合計概算)/@売上合計概算))
              ,FGC_LastModifyDate = GETDATE()
        WHERE 処理日     = @粗利処理日
          AND 見積NO     = @粗利見積NO
          AND 管理NO     = @粗利管理NO
          AND 成約NO     = @粗利成約NO
          AND 成約NO枝番 = @粗利成約NO枝番
          AND 成約NO行   = @粗利成約NO行
       

       FETCH NEXT FROM curSaikeisan
        INTO @粗利処理日
            ,@粗利見積NO              
            ,@粗利管理NO              
            ,@粗利成約NO              
            ,@粗利成約NO枝番          
            ,@粗利成約NO行            
            ,@粗利請求項目CD          
            ,@粗利請求項目通貨CD      
            ,@粗利請求項目単位CD      
            ,@粗利請求項目単価        
            ,@粗利CHARGE通貨単位CD1   
            ,@粗利CHARGE単価1         
            ,@粗利CHARGE通貨単位CD2   
            ,@粗利CHARGE単価2         
            ,@粗利CHARGE通貨単位CD3   
            ,@粗利CHARGE単価3         
            ,@粗利CHARGE通貨単位CD4   
            ,@粗利CHARGE単価4         
            ,@粗利CHARGE通貨単位CD5   
            ,@粗利CHARGE単価5         
            ,@粗利CHARGE通貨単位CD6   
            ,@粗利CHARGE単価6         
            ,@粗利CHARGE通貨単位CD7   
            ,@粗利CHARGE単価7         
            ,@粗利CHARGE通貨単位CD8   
            ,@粗利CHARGE単価8         
            ,@粗利CHARGE通貨単位CD9   
            ,@粗利CHARGE単価9         
            ,@粗利CHARGE通貨単位CD10  
            ,@粗利CHARGE単価10        
            ,@粗利CHARGE通貨単位CD11  
            ,@粗利CHARGE単価11        
            ,@粗利CHARGE通貨単位CD12  
            ,@粗利CHARGE単価12        
            ,@粗利CHARGE通貨単位CD13  
            ,@粗利CHARGE単価13        
            ,@粗利CHARGE通貨単位CD14  
            ,@粗利CHARGE単価14        
            ,@粗利CHARGE通貨単位CD15  
            ,@粗利CHARGE単価15        
            ,@粗利CHARGE通貨単位CD16  
            ,@粗利CHARGE単価16        
            ,@粗利CHARGE通貨単位CD17  
            ,@粗利CHARGE単価17        
            ,@粗利CHARGE通貨単位CD18  
            ,@粗利CHARGE単価18        
            ,@粗利CHARGE通貨単位CD19  
            ,@粗利CHARGE単価19        
            ,@粗利CHARGE通貨単位CD20  
            ,@粗利CHARGE単価20        
            ,@粗利TTS通貨CD           
            ,@粗利TTS単価             
            ,@粗利BASEFREIGHT通貨CD   
            ,@粗利BASEFREIGHT単価     
            ,@粗利GRI通貨CD           
            ,@粗利GRI単価             
            ,@粗利D_O_CHARGE通貨単位CD
            ,@粗利D_O_CHARGE単価
		--　仕入金額の計算方法変更⑤ 2025.05.08　▽
         ,@粗利CHARGECD1
         ,@粗利CHARGECD2
         ,@粗利CHARGECD3
	     ,@粗利CHARGECD4
         ,@粗利CHARGECD5
         ,@粗利CHARGECD6
         ,@粗利CHARGECD7
         ,@粗利CHARGECD8
         ,@粗利CHARGECD9
         ,@粗利CHARGECD10
         ,@粗利CHARGECD11
         ,@粗利CHARGECD12
         ,@粗利CHARGECD13
         ,@粗利CHARGECD14
         ,@粗利CHARGECD15
         ,@粗利CHARGECD16
         ,@粗利CHARGECD17
         ,@粗利CHARGECD18
         ,@粗利CHARGECD19
         ,@粗利CHARGECD20
		--　仕入金額の計算方法変更⑤ 2025.05.08　△
		;
      END;-- LOOP

     CLOSE curSaikeisan;
     DEALLOCATE curSaikeisan;



    SET  @out_return =1  -- 正常終了
    SET  @out_message=''


  END TRY  
  BEGIN CATCH 
    SET @out_return = 0;  -- 異常終了
    SET @out_message = ERROR_MESSAGE();
  END CATCH;
END;

GO

