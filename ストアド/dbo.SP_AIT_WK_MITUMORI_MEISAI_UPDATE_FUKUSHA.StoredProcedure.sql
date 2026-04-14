USE [testfg]
GO

/****** Object:  StoredProcedure [dbo].[SP_AIT_WK_MITUMORI_MEISAI_UPDATE_FUKUSHA]    Script Date: 2026/01/20 9:39:03 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

/**************************************************************
'*機能：見積管理画面から複写する処理
'*処理概要： 複写時に仕入を最新にする。
'*            FAKはFAKの最新。NAMEDはNAMEDの最新とする
'*           
'*      
'*
'*作成者：
'*作成日：
'*最終更新者：H.N
'*最終更新日：2024/11/13
'**************************************************************/

CREATE PROCEDURE [dbo].[SP_AIT_WK_MITUMORI_MEISAI_UPDATE_FUKUSHA]
  @WK_管理NO            nvarchar(36)   
, @in_CreateUserID      NVARCHAR(100)
, @in_CreateProgramID   NVARCHAR(100)
, @out_return BIT OUTPUT
, @out_message NVARCHAR(MAX) OUTPUT

AS
BEGIN
  BEGIN TRY

    --見積項目
    DECLARE @見積WK_管理NO  nvarchar(36)
    DECLARE @見積使用ユーザ  nvarchar(500)
    DECLARE @見積仕入売価  nvarchar(5)
    DECLARE @見積管理NO  nvarchar(36)
    DECLARE @見積担当者CD  nvarchar(30)
    DECLARE @見積処理区分  nvarchar(1)
    DECLARE @見積成約NO  nvarchar(12)
    DECLARE @見積成約NO枝番  nvarchar(4)
    DECLARE @見積成約NO行番  nvarchar(2)
    DECLARE @見積貨物区分  nvarchar(1)
    DECLARE @見積契約顧客区分  nvarchar(1)
    DECLARE @見積請求先CD  nvarchar(9)
    DECLARE @見積成約先状況1  nvarchar(50)
    DECLARE @見積成約先状況2  nvarchar(50)
    DECLARE @見積成約先状況3  nvarchar(50)
    DECLARE @見積成約先状況4  nvarchar(50)
    DECLARE @見積成約先状況5  nvarchar(50)
    DECLARE @見積成約先状況6  nvarchar(50)
    DECLARE @見積作業形態CD  nvarchar(4)
    DECLARE @見積荷主CD  nvarchar(10)
    DECLARE @見積契約期間開始日  date
    DECLARE @見積契約期間終了日  date
    DECLARE @見積発地CD  nvarchar(5)
    DECLARE @見積船社CD  nvarchar(3)
    DECLARE @見積ルートCD  nvarchar(5)
    DECLARE @見積着地CD  nvarchar(5)
    DECLARE @見積請求項目CD  nvarchar(4)
    DECLARE @見積請求項目通貨CD  nvarchar(4)
    DECLARE @見積請求項目単位CD  nvarchar(4)
    DECLARE @見積請求項目単価  DECIMAL(12, 0)
    DECLARE @見積備考  nvarchar(100)
    DECLARE @見積運送形態CD  nvarchar(4)
    DECLARE @見積発地2CD  nvarchar(5)
    DECLARE @見積発地2住所  nvarchar(100)
    DECLARE @見積着地2CD  nvarchar(5)
    DECLARE @見積着地2住所  nvarchar(100)
    DECLARE @見積CHARGECD1  nvarchar(4)
    DECLARE @見積CHARGE通貨単位CD1  nvarchar(4)
    DECLARE @見積CHARGE単位CD1  nvarchar(4)
    DECLARE @見積CHARGE単価1  DECIMAL(12, 0)
    DECLARE @見積CHARGECD2  nvarchar(4)
    DECLARE @見積CHARGE通貨単位CD2  nvarchar(4)
    DECLARE @見積CHARGE単位CD2  nvarchar(4)
    DECLARE @見積CHARGE単価2  DECIMAL(12, 0)
    DECLARE @見積CHARGECD3  nvarchar(4)
    DECLARE @見積CHARGE通貨単位CD3  nvarchar(4)
    DECLARE @見積CHARGE単位CD3  nvarchar(4)
    DECLARE @見積CHARGE単価3  DECIMAL(12, 0)
    DECLARE @見積CHARGECD4  nvarchar(4)
    DECLARE @見積CHARGE通貨単位CD4  nvarchar(4)
    DECLARE @見積CHARGE単位CD4  nvarchar(4)
    DECLARE @見積CHARGE単価4  DECIMAL(12, 0)
    DECLARE @見積CHARGECD5  nvarchar(4)
    DECLARE @見積CHARGE通貨単位CD5  nvarchar(4)
    DECLARE @見積CHARGE単位CD5  nvarchar(4)
    DECLARE @見積CHARGE単価5  DECIMAL(12, 0)
    DECLARE @見積CHARGECD6  nvarchar(4)
    DECLARE @見積CHARGE通貨単位CD6  nvarchar(4)
    DECLARE @見積CHARGE単位CD6  nvarchar(4)
    DECLARE @見積CHARGE単価6  DECIMAL(12, 0)
    DECLARE @見積CHARGECD7  nvarchar(4)
    DECLARE @見積CHARGE通貨単位CD7  nvarchar(4)
    DECLARE @見積CHARGE単位CD7  nvarchar(4)
    DECLARE @見積CHARGE単価7  DECIMAL(12, 0)
    DECLARE @見積CHARGECD8  nvarchar(4)
    DECLARE @見積CHARGE通貨単位CD8  nvarchar(4)
    DECLARE @見積CHARGE単位CD8  nvarchar(4)
    DECLARE @見積CHARGE単価8  DECIMAL(12, 0)
    DECLARE @見積CHARGECD9  nvarchar(4)
    DECLARE @見積CHARGE通貨単位CD9  nvarchar(4)
    DECLARE @見積CHARGE単位CD9  nvarchar(4)
    DECLARE @見積CHARGE単価9  DECIMAL(12, 0)
    DECLARE @見積CHARGECD10  nvarchar(4)
    DECLARE @見積CHARGE通貨単位CD10  nvarchar(4)
    DECLARE @見積CHARGE単位CD10  nvarchar(4)
    DECLARE @見積CHARGE単価10  DECIMAL(12, 0)
    DECLARE @見積CHARGECD11  nvarchar(4)
    DECLARE @見積CHARGE通貨単位CD11  nvarchar(4)
    DECLARE @見積CHARGE単位CD11  nvarchar(4)
    DECLARE @見積CHARGE単価11  DECIMAL(12, 0)
    DECLARE @見積CHARGECD12  nvarchar(4)
    DECLARE @見積CHARGE通貨単位CD12  nvarchar(4)
    DECLARE @見積CHARGE単位CD12  nvarchar(4)
    DECLARE @見積CHARGE単価12  DECIMAL(12, 0)
    DECLARE @見積CHARGECD13  nvarchar(4)
    DECLARE @見積CHARGE通貨単位CD13  nvarchar(4)
    DECLARE @見積CHARGE単位CD13  nvarchar(4)
    DECLARE @見積CHARGE単価13  DECIMAL(12, 0)
    DECLARE @見積CHARGECD14  nvarchar(4)
    DECLARE @見積CHARGE通貨単位CD14  nvarchar(4)
    DECLARE @見積CHARGE単位CD14  nvarchar(4)
    DECLARE @見積CHARGE単価14  DECIMAL(12, 0)
    DECLARE @見積CHARGECD15  nvarchar(4)
    DECLARE @見積CHARGE通貨単位CD15  nvarchar(4)
    DECLARE @見積CHARGE単位CD15  nvarchar(4)
    DECLARE @見積CHARGE単価15  DECIMAL(12, 0)
    DECLARE @見積CHARGECD16  nvarchar(4)
    DECLARE @見積CHARGE通貨単位CD16  nvarchar(4)
    DECLARE @見積CHARGE単位CD16  nvarchar(4)
    DECLARE @見積CHARGE単価16  DECIMAL(12, 0)
    DECLARE @見積CHARGECD17  nvarchar(4)
    DECLARE @見積CHARGE通貨単位CD17  nvarchar(4)
    DECLARE @見積CHARGE単位CD17  nvarchar(4)
    DECLARE @見積CHARGE単価17  DECIMAL(12, 0)
    DECLARE @見積CHARGECD18  nvarchar(4)
    DECLARE @見積CHARGE通貨単位CD18  nvarchar(4)
    DECLARE @見積CHARGE単位CD18  nvarchar(4)
    DECLARE @見積CHARGE単価18  DECIMAL(12, 0)
    DECLARE @見積CHARGECD19  nvarchar(4)
    DECLARE @見積CHARGE通貨単位CD19  nvarchar(4)
    DECLARE @見積CHARGE単位CD19  nvarchar(4)
    DECLARE @見積CHARGE単価19  DECIMAL(12, 0)
    DECLARE @見積CHARGECD20  nvarchar(4)
    DECLARE @見積CHARGE通貨単位CD20  nvarchar(4)
    DECLARE @見積CHARGE単位CD20  nvarchar(4)
    DECLARE @見積CHARGE単価20  DECIMAL(12, 0)
    DECLARE @見積TTS通貨CD  nvarchar(4)
    DECLARE @見積TTS単価  DECIMAL(12, 0)
    DECLARE @見積BASEFREIGHT通貨CD  nvarchar(4)
    DECLARE @見積BASEFREIGHT単価  DECIMAL(12, 0)
    DECLARE @見積GRI通貨CD  nvarchar(4)
    DECLARE @見積GRI単価  DECIMAL(12, 0)
    DECLARE @見積FREETIME  nvarchar(10)
    DECLARE @見積FREETIME備考  nvarchar(100)
    DECLARE @見積合計概算  DECIMAL(12, 0)
    DECLARE @見積粗利  DECIMAL(12, 0)
    DECLARE @見積粗利率  DECIMAL(12, 0)
    DECLARE @見積サーチャージ改定日  date
    DECLARE @見積D_O_CHARGECD  nvarchar(4)
    DECLARE @見積D_O_CHARGE通貨単位CD  nvarchar(4)
    DECLARE @見積D_O_CHARGE単位CD  nvarchar(4)
    DECLARE @見積D_O_CHARGE単価  DECIMAL(12, 0)
    DECLARE @見積連携状態FLG  nvarchar(1)
    DECLARE @見積並び順_契約期間開始日  date
    DECLARE @見積並び順_契約期間終了日  date
    DECLARE @見積並び順_発地CD  nvarchar(5)
    DECLARE @見積並び順_船社CD  nvarchar(3)
    DECLARE @見積並び順_ルートCD  nvarchar(5)
    DECLARE @見積並び順_着地CD  nvarchar(5)
    DECLARE @見積並び順_FREETIME  nvarchar(10)
    DECLARE @見積並び順_請求項目単位CD  nvarchar(4)
    DECLARE @見積FAKフラグ  nvarchar(1)
	DECLARE @見積Freight区分  nvarchar(2)  -- Freight区分を更新条件に追加 2025.07.31
	--売価更新処理を追加 2025/11/27 Totec-S
	DECLARE @売価CHARGE単価1  DECIMAL(12, 0)
	DECLARE @売価CHARGE単価2  DECIMAL(12, 0)
	DECLARE @売価CHARGE単価3  DECIMAL(12, 0)
	DECLARE @売価CHARGE単価4  DECIMAL(12, 0)
	DECLARE @売価CHARGE単価5  DECIMAL(12, 0)
	DECLARE @売価CHARGE単価6  DECIMAL(12, 0)
	DECLARE @売価CHARGE単価7  DECIMAL(12, 0)
	DECLARE @売価CHARGE単価8  DECIMAL(12, 0)
	DECLARE @売価CHARGE単価9  DECIMAL(12, 0)
	DECLARE @売価CHARGE単価10  DECIMAL(12, 0)
	DECLARE @売価CHARGE単価11  DECIMAL(12, 0)
	DECLARE @売価CHARGE単価12  DECIMAL(12, 0)
	DECLARE @売価CHARGE単価13  DECIMAL(12, 0)
	DECLARE @売価CHARGE単価14  DECIMAL(12, 0)
	DECLARE @売価CHARGE単価15  DECIMAL(12, 0)
	DECLARE @売価CHARGE単価16  DECIMAL(12, 0)
	DECLARE @売価CHARGE単価17  DECIMAL(12, 0)
	DECLARE @売価CHARGE単価18  DECIMAL(12, 0)
	DECLARE @売価CHARGE単価19  DECIMAL(12, 0)
	DECLARE @売価CHARGE単価20  DECIMAL(12, 0)
    DECLARE @売価BASEFREIGHT単価  DECIMAL(12, 0)
    DECLARE @売価GRI単価  DECIMAL(12, 0)
	--売価更新処理を追加 2025/11/27 Totec-E
------------------------------------------------

    DECLARE @UPD仕入管理NO   nvarchar(36)
    DECLARE @UPD売価管理NO   nvarchar(36)


    DECLARE @OUT_CHARGECD   NVARCHAR(4)
    DECLARE @OUT_CHARGE通貨単位CD NVARCHAR(4)
    DECLARE @OUT_CHARGE単位CD NVARCHAR(4)
    DECLARE @OUT_CHARGE単価   DECIMAL(12, 0)

    DECLARE @原価項目通貨CD  NVARCHAR(4)
    DECLARE @原価項目単位CD  NVARCHAR(4)
    DECLARE @原価項目単価    DECIMAL(12, 0)

    DECLARE @原価契約期間開始日  date
    DECLARE @原価契約期間終了日  date

    --有効期限違いで同一Keyのエラーチェック処理を追加  2024/10/22 Nomoto-S
    DECLARE @検索件数 int
    DECLARE @エラールート名称 NVARCHAR(100)
    DECLARE @エラー船社       NVARCHAR(100)
    DECLARE @エラー発地       NVARCHAR(100)
    DECLARE @エラー着地       NVARCHAR(100)
    DECLARE @作業形態CD       NVARCHAR(100)
	DECLARE @エラーNAMED      NVARCHAR(100)
    --有効期限違いで同一Keyのエラーチェック処理を追加  2024/10/22 Nomoto-E

    --有効期限違いで同一Keyのエラーチェック処理を追加  2024/10/22 Nomoto-S

    SELECT TOP 1
          @エラールート名称 = MAX(M_ROOT.ルート略称名)
          ,@エラー船社 = MAX(M_船社.取引先正式名)
          ,@エラー発地 = MAX(M_発地.港正式名)
          ,@エラー着地 = MAX(M_着地.港正式名)
		  ,@エラーNAMED = MAX(M_NAMED.取引先正式名)
      FROM WK_見積明細情報 WK_見積明細
           LEFT JOIN M_SB_ルート M_ROOT
                  ON WK_見積明細.ルートCD = M_ROOT.ルートコード
           LEFT JOIN M_SB_取引先 M_船社
                  ON WK_見積明細.船社CD = M_船社.取引先コード
           LEFT JOIN M_SB_港 M_発地
                  ON WK_見積明細.発地CD = M_発地.港コード
           LEFT JOIN M_SB_港 M_着地
                  ON WK_見積明細.着地CD = M_着地.港コード
	       LEFT JOIN M_SB_取引先 M_NAMED
		          ON WK_見積明細.請求先CD = M_NAMED.取引先コード
     WHERE WK_管理NO = @WK_管理NO
  GROUP BY WK_管理NO
          ,仕入売価
          ,ルートCD
          ,船社CD
          ,発地CD
          ,着地CD
          ,作業形態CD
          ,請求項目単位CD
          ,請求先CD
    HAVING COUNT(*)>1
     
     SET  @検索件数 = @@ROWCOUNT;
     IF @検索件数 <> 0
       BEGIN
         --ERROR
         SET @out_return = 0;  -- 異常終了
         SET @out_message = '【重複エラー】同一サービス、船社、発地、着地の場合で複数期限がある場合は参照見積ボタンは利用出来ません。' + CHAR(13) + CHAR(10) + @エラールート名称 + ' ' + @エラー船社 + ' ' + @エラー発地 + ' ' + @エラー着地 + ' '  + @エラーNAMED;
         RETURN;
       END


    --有効期限違いで同一Keyのエラーチェック処理を追加  2024/10/22 Nomoto-E



    -- WK_見積明細情報 のKeyはWK_管理NOと管理NOと使用ユーザと仕入売価

     --①WK_管理NOよりWK_見積明細情報取得(仕入)
    -- カーソル宣言
    DECLARE cur CURSOR
      LOCAL FAST_FORWARD 
    FOR
      SELECT 
             A.WK_管理NO
            ,A.使用ユーザ
            ,A.仕入売価
            ,A.管理NO
            ,A.担当者CD
            ,A.処理区分
            ,A.成約NO
            ,A.成約NO枝番
            ,A.成約NO行番
            ,A.貨物区分
            ,A.契約顧客区分
            ,A.請求先CD
            ,A.成約先状況1
            ,A.成約先状況2
            ,A.成約先状況3
            ,A.成約先状況4
            ,A.成約先状況5
            ,A.成約先状況6
            ,A.作業形態CD
            ,A.荷主CD
            ,A.契約期間開始日
            ,A.契約期間終了日
            ,A.発地CD
            ,A.船社CD
            ,A.ルートCD
            ,A.着地CD
            ,A.請求項目CD
            ,A.請求項目通貨CD
            ,A.請求項目単位CD
            ,A.請求項目単価
            ,A.備考
            ,A.運送形態CD
            ,A.発地2CD
            ,A.発地2住所
            ,A.着地2CD
            ,A.着地2住所
            ,A.CHARGECD1
            ,A.CHARGE通貨単位CD1
            ,A.CHARGE単位CD1
            ,A.CHARGE単価1
            ,A.CHARGECD2
            ,A.CHARGE通貨単位CD2
            ,A.CHARGE単位CD2
            ,A.CHARGE単価2
            ,A.CHARGECD3
            ,A.CHARGE通貨単位CD3
            ,A.CHARGE単位CD3
            ,A.CHARGE単価3
            ,A.CHARGECD4
            ,A.CHARGE通貨単位CD4
            ,A.CHARGE単位CD4
            ,A.CHARGE単価4
            ,A.CHARGECD5
            ,A.CHARGE通貨単位CD5
            ,A.CHARGE単位CD5
            ,A.CHARGE単価5
            ,A.CHARGECD6
            ,A.CHARGE通貨単位CD6
            ,A.CHARGE単位CD6
            ,A.CHARGE単価6
            ,A.CHARGECD7
            ,A.CHARGE通貨単位CD7
            ,A.CHARGE単位CD7
            ,A.CHARGE単価7
            ,A.CHARGECD8
            ,A.CHARGE通貨単位CD8
            ,A.CHARGE単位CD8
            ,A.CHARGE単価8
            ,A.CHARGECD9
            ,A.CHARGE通貨単位CD9
            ,A.CHARGE単位CD9
            ,A.CHARGE単価9
            ,A.CHARGECD10
            ,A.CHARGE通貨単位CD10
            ,A.CHARGE単位CD10
            ,A.CHARGE単価10
            ,A.CHARGECD11
            ,A.CHARGE通貨単位CD11
            ,A.CHARGE単位CD11
            ,A.CHARGE単価11
            ,A.CHARGECD12
            ,A.CHARGE通貨単位CD12
            ,A.CHARGE単位CD12
            ,A.CHARGE単価12
            ,A.CHARGECD13
            ,A.CHARGE通貨単位CD13
            ,A.CHARGE単位CD13
            ,A.CHARGE単価13
            ,A.CHARGECD14
            ,A.CHARGE通貨単位CD14
            ,A.CHARGE単位CD14
            ,A.CHARGE単価14
            ,A.CHARGECD15
            ,A.CHARGE通貨単位CD15
            ,A.CHARGE単位CD15
            ,A.CHARGE単価15
            ,A.CHARGECD16
            ,A.CHARGE通貨単位CD16
            ,A.CHARGE単位CD16
            ,A.CHARGE単価16
            ,A.CHARGECD17
            ,A.CHARGE通貨単位CD17
            ,A.CHARGE単位CD17
            ,A.CHARGE単価17
            ,A.CHARGECD18
            ,A.CHARGE通貨単位CD18
            ,A.CHARGE単位CD18
            ,A.CHARGE単価18
            ,A.CHARGECD19
            ,A.CHARGE通貨単位CD19
            ,A.CHARGE単位CD19
            ,A.CHARGE単価19
            ,A.CHARGECD20
            ,A.CHARGE通貨単位CD20
            ,A.CHARGE単位CD20
            ,A.CHARGE単価20
            ,A.TTS通貨CD
            ,A.TTS単価
            ,A.BASEFREIGHT通貨CD
            ,A.BASEFREIGHT単価
            ,A.GRI通貨CD
            ,A.GRI単価
            ,A.FREETIME
            ,A.FREETIME備考
            ,A.合計概算
            ,A.粗利
            ,A.粗利率
            ,A.サーチャージ改定日
            ,A.D_O_CHARGECD
            ,A.D_O_CHARGE通貨単位CD
            ,A.D_O_CHARGE単位CD
            ,A.D_O_CHARGE単価
            ,A.連携状態FLG
            ,A.並び順_契約期間開始日
            ,A.並び順_契約期間終了日
            ,A.並び順_発地CD
            ,A.並び順_船社CD
            ,A.並び順_ルートCD
            ,A.並び順_着地CD
            ,A.並び順_FREETIME
            ,A.並び順_請求項目単位CD
            ,A.FAKフラグ
            ,A.Freight区分  -- Freight区分を更新条件に追加 2025.07.31
        FROM WK_見積明細情報 A

       WHERE A.WK_管理NO= @WK_管理NO
         AND A.仕入売価 = '仕入'
    ORDER BY 管理NO;

      OPEN cur;
      -- 先頭レコード読み込み
      FETCH NEXT FROM cur
       INTO 
           @見積WK_管理NO
          ,@見積使用ユーザ
          ,@見積仕入売価
          ,@見積管理NO
          ,@見積担当者CD
          ,@見積処理区分
          ,@見積成約NO
          ,@見積成約NO枝番
          ,@見積成約NO行番
          ,@見積貨物区分
          ,@見積契約顧客区分
          ,@見積請求先CD
          ,@見積成約先状況1
          ,@見積成約先状況2
          ,@見積成約先状況3
          ,@見積成約先状況4
          ,@見積成約先状況5
          ,@見積成約先状況6
          ,@見積作業形態CD
          ,@見積荷主CD
          ,@見積契約期間開始日
          ,@見積契約期間終了日
          ,@見積発地CD
          ,@見積船社CD
          ,@見積ルートCD
          ,@見積着地CD
          ,@見積請求項目CD
          ,@見積請求項目通貨CD
          ,@見積請求項目単位CD
          ,@見積請求項目単価
          ,@見積備考
          ,@見積運送形態CD
          ,@見積発地2CD
          ,@見積発地2住所
          ,@見積着地2CD
          ,@見積着地2住所
          ,@見積CHARGECD1
          ,@見積CHARGE通貨単位CD1
          ,@見積CHARGE単位CD1
          ,@見積CHARGE単価1
          ,@見積CHARGECD2
          ,@見積CHARGE通貨単位CD2
          ,@見積CHARGE単位CD2
          ,@見積CHARGE単価2
          ,@見積CHARGECD3
          ,@見積CHARGE通貨単位CD3
          ,@見積CHARGE単位CD3
          ,@見積CHARGE単価3
          ,@見積CHARGECD4
          ,@見積CHARGE通貨単位CD4
          ,@見積CHARGE単位CD4
          ,@見積CHARGE単価4
          ,@見積CHARGECD5
          ,@見積CHARGE通貨単位CD5
          ,@見積CHARGE単位CD5
          ,@見積CHARGE単価5
          ,@見積CHARGECD6
          ,@見積CHARGE通貨単位CD6
          ,@見積CHARGE単位CD6
          ,@見積CHARGE単価6
          ,@見積CHARGECD7
          ,@見積CHARGE通貨単位CD7
          ,@見積CHARGE単位CD7
          ,@見積CHARGE単価7
          ,@見積CHARGECD8
          ,@見積CHARGE通貨単位CD8
          ,@見積CHARGE単位CD8
          ,@見積CHARGE単価8
          ,@見積CHARGECD9
          ,@見積CHARGE通貨単位CD9
          ,@見積CHARGE単位CD9
          ,@見積CHARGE単価9
          ,@見積CHARGECD10
          ,@見積CHARGE通貨単位CD10
          ,@見積CHARGE単位CD10
          ,@見積CHARGE単価10
          ,@見積CHARGECD11
          ,@見積CHARGE通貨単位CD11
          ,@見積CHARGE単位CD11
          ,@見積CHARGE単価11
          ,@見積CHARGECD12
          ,@見積CHARGE通貨単位CD12
          ,@見積CHARGE単位CD12
          ,@見積CHARGE単価12
          ,@見積CHARGECD13
          ,@見積CHARGE通貨単位CD13
          ,@見積CHARGE単位CD13
          ,@見積CHARGE単価13
          ,@見積CHARGECD14
          ,@見積CHARGE通貨単位CD14
          ,@見積CHARGE単位CD14
          ,@見積CHARGE単価14
          ,@見積CHARGECD15
          ,@見積CHARGE通貨単位CD15
          ,@見積CHARGE単位CD15
          ,@見積CHARGE単価15
          ,@見積CHARGECD16
          ,@見積CHARGE通貨単位CD16
          ,@見積CHARGE単位CD16
          ,@見積CHARGE単価16
          ,@見積CHARGECD17
          ,@見積CHARGE通貨単位CD17
          ,@見積CHARGE単位CD17
          ,@見積CHARGE単価17
          ,@見積CHARGECD18
          ,@見積CHARGE通貨単位CD18
          ,@見積CHARGE単位CD18
          ,@見積CHARGE単価18
          ,@見積CHARGECD19
          ,@見積CHARGE通貨単位CD19
          ,@見積CHARGE単位CD19
          ,@見積CHARGE単価19
          ,@見積CHARGECD20
          ,@見積CHARGE通貨単位CD20
          ,@見積CHARGE単位CD20
          ,@見積CHARGE単価20
          ,@見積TTS通貨CD
          ,@見積TTS単価
          ,@見積BASEFREIGHT通貨CD
          ,@見積BASEFREIGHT単価
          ,@見積GRI通貨CD
          ,@見積GRI単価
          ,@見積FREETIME
          ,@見積FREETIME備考
          ,@見積合計概算
          ,@見積粗利
          ,@見積粗利率
          ,@見積サーチャージ改定日
          ,@見積D_O_CHARGECD
          ,@見積D_O_CHARGE通貨単位CD
          ,@見積D_O_CHARGE単位CD
          ,@見積D_O_CHARGE単価
          ,@見積連携状態FLG
          ,@見積並び順_契約期間開始日
          ,@見積並び順_契約期間終了日
          ,@見積並び順_発地CD
          ,@見積並び順_船社CD
          ,@見積並び順_ルートCD
          ,@見積並び順_着地CD
          ,@見積並び順_FREETIME
          ,@見積並び順_請求項目単位CD
          ,@見積FAKフラグ
		  ,@見積Freight区分  -- Freight区分を更新条件に追加 2025.07.31

     --②-1 CHARGECD CHARGE通貨単位CD 共にnullでなければストアドコールしKeyコードから金額取得
     --②-2 Keyから取得先（更新後）の仕入の管理NOを取得
     --②-3 SURCHARGE1～SURCHARGE20(②で取得した仕入の管理NOとSurchargeCdで参照する)


     WHILE @@FETCH_STATUS = 0
     BEGIN

       SET @UPD仕入管理NO = NULL;
       
       --NamedとFAKで処理分岐及び条件にFreeTimeを追加 2024/09/02 Nomoto-S
       
       IF @見積請求先CD = 'FAK00001'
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
/* 最新仕入取得処理からFREETIMEを除外 2024/10/01 NOMOTO-S */
--              AND ISNULL(T_仕入SB.FREETIME,'') = IIF(@見積FREETIME IS NULL, ISNULL(T_仕入SB.FREETIME,'') ,@見積FREETIME)
/* 最新仕入取得処理からFREETIMEを除外 2024/10/01 NOMOTO-E */
              AND (T_仕入SB.成約先状況5 = '' OR T_仕入SB.成約先状況5 IS NULL)
		      --　Freight区分を条件に追加 2025.07.31　▽
              AND T_仕入SB.Freight区分    = @見積Freight区分
		      --　Freight区分を条件に追加 2025.07.31　△
        ORDER BY 契約期間終了日 DESC
               , 契約期間開始日 DESC;
         END;

       ELSE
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
/* 最新仕入取得処理からFREETIMEを除外 2024/10/01 NOMOTO-S */
--              AND ISNULL(T_仕入SB.FREETIME,'') = IIF(@見積FREETIME IS NULL, ISNULL(T_仕入SB.FREETIME,'') ,@見積FREETIME)
/* 最新仕入取得処理からFREETIMEを除外 2024/10/01 NOMOTO-E */
		      --　Freight区分を条件に追加 2025.07.31　▽
              AND T_仕入SB.Freight区分    = @見積Freight区分
		      --　Freight区分を条件に追加 2025.07.31　△
        ORDER BY 契約期間終了日 DESC
               , 契約期間開始日 DESC;
         END;

       --NamedとFAKで処理分岐及び条件にFreeTimeを追加 2024/09/02 Nomoto-E

       IF @UPD仕入管理NO IS NOT NULL 
         BEGIN
         /* 2024/07/30 FAK,NAMEDに関わらず海上運賃を更新する Kuriyma-S */
--           IF @見積FAKフラグ = '1' -- 仕入れかつ、FAKの場合のみ海上運賃を更新
--           BEGIN
             /*仕入のみ海上運賃も更新*/
             SELECT  @原価項目通貨CD     =   原価項目通貨CD
                    ,@原価項目単位CD     =   原価項目単位CD
                    ,@原価項目単価       =   原価項目単価
                    ,@原価契約期間開始日 =   契約期間開始日
                    ,@原価契約期間終了日 =   契約期間終了日
/*FREETIMEもセットするように修正 2024/10/01 NOMOTO-S */
--                  ,@見積FREETIME       =   FREETIME
/*FREETIMEもセットするように修正 2024/10/01 NOMOTO-E */

				-- FREETIMEを更新対象に追加 2025.06.06 ▽
                  ,@見積FREETIME         =   FREETIME
                  ,@見積FREETIME備考     =   FREETIME備考
                  ,@見積並び順_FREETIME  =   FREETIME
				-- FREETIMEを更新対象に追加 2025.06.06 △

               FROM T_仕入SB連携情報
              WHERE 管理NO = @UPD仕入管理NO ;

             IF    (@原価項目単価 IS NOT NULL ) 
             BEGIN
               SET @見積請求項目通貨CD = @原価項目通貨CD 
               SET @見積請求項目単価   = @原価項目単価
               SET @見積GRI通貨CD      = @原価項目通貨CD 
               SET @見積GRI単価        = @原価項目単価
               SET @見積BASEFREIGHT通貨CD = @原価項目通貨CD 
               SET @見積BASEFREIGHT単価   = @原価項目単価

               SET @見積契約期間開始日 = @原価契約期間開始日
               SET @見積契約期間終了日 = @原価契約期間終了日

             END
 --          END 
         /* 2024/07/30 FAK,NAMEDに関わらず海上運賃を更新する Kuriyma-E */

             --ストアド呼ぶ
           IF    (@見積CHARGECD1 IS NOT NULL AND @見積CHARGECD1 <>'' ) 
           BEGIN
             EXEC SP_AIT_GET_SIIRE_SURCHARGE @UPD仕入管理NO,@見積CHARGECD1,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL 
             BEGIN
               SET @見積CHARGE通貨単位CD1    = @out_CHARGE通貨単位CD
               SET @見積CHARGE単位CD1        = @out_CHARGE単位CD
               SET @見積CHARGE単価1          = @out_CHARGE単価
             END
           END

           IF    (@見積CHARGECD2 IS NOT NULL AND  @見積CHARGECD2 <>'' )
           BEGIN
             EXEC SP_AIT_GET_SIIRE_SURCHARGE @UPD仕入管理NO,@見積CHARGECD2,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
               SET @見積CHARGE通貨単位CD2    = @out_CHARGE通貨単位CD
               SET @見積CHARGE単位CD2        = @out_CHARGE単位CD
               SET @見積CHARGE単価2          = @out_CHARGE単価
             END
           END

           IF    (@見積CHARGECD3 IS NOT NULL AND  @見積CHARGECD3 <>'' )
           BEGIN
             EXEC SP_AIT_GET_SIIRE_SURCHARGE @UPD仕入管理NO,@見積CHARGECD3,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
               SET @見積CHARGE通貨単位CD3    = @out_CHARGE通貨単位CD
               SET @見積CHARGE単位CD3        = @out_CHARGE単位CD
               SET @見積CHARGE単価3          = @out_CHARGE単価
             END
           END

           IF    (@見積CHARGECD4 IS NOT NULL AND  @見積CHARGECD4 <>'' )
           BEGIN
             EXEC SP_AIT_GET_SIIRE_SURCHARGE @UPD仕入管理NO,@見積CHARGECD4,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
               SET @見積CHARGE通貨単位CD4    = @out_CHARGE通貨単位CD
               SET @見積CHARGE単位CD4        = @out_CHARGE単位CD
               SET @見積CHARGE単価4          = @out_CHARGE単価
             END
           END

           IF    (@見積CHARGECD5 IS NOT NULL AND  @見積CHARGECD5 <>'' )
           BEGIN
             EXEC SP_AIT_GET_SIIRE_SURCHARGE @UPD仕入管理NO,@見積CHARGECD5,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
               SET @見積CHARGE通貨単位CD5    = @out_CHARGE通貨単位CD
               SET @見積CHARGE単位CD5        = @out_CHARGE単位CD
               SET @見積CHARGE単価5          = @out_CHARGE単価
             END
           END

           IF    (@見積CHARGECD6 IS NOT NULL AND  @見積CHARGECD6 <>'' )
           BEGIN
             EXEC SP_AIT_GET_SIIRE_SURCHARGE @UPD仕入管理NO,@見積CHARGECD6,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
               SET @見積CHARGE通貨単位CD6    = @out_CHARGE通貨単位CD
               SET @見積CHARGE単位CD6        = @out_CHARGE単位CD
               SET @見積CHARGE単価6          = @out_CHARGE単価
             END
           END

           IF    (@見積CHARGECD7 IS NOT NULL AND  @見積CHARGECD7 <>'' )
           BEGIN
             EXEC SP_AIT_GET_SIIRE_SURCHARGE @UPD仕入管理NO,@見積CHARGECD7,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
               SET @見積CHARGE通貨単位CD7    = @out_CHARGE通貨単位CD
               SET @見積CHARGE単位CD7        = @out_CHARGE単位CD
               SET @見積CHARGE単価7          = @out_CHARGE単価
             END
           END

           IF    (@見積CHARGECD8 IS NOT NULL AND  @見積CHARGECD8 <>'' )
           BEGIN
             EXEC SP_AIT_GET_SIIRE_SURCHARGE @UPD仕入管理NO,@見積CHARGECD8,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
               SET @見積CHARGE通貨単位CD8    = @out_CHARGE通貨単位CD
               SET @見積CHARGE単位CD8        = @out_CHARGE単位CD
               SET @見積CHARGE単価8          = @out_CHARGE単価
             END
           END

           IF    (@見積CHARGECD9 IS NOT NULL AND  @見積CHARGECD9 <>'' )
           BEGIN
             EXEC SP_AIT_GET_SIIRE_SURCHARGE @UPD仕入管理NO,@見積CHARGECD9,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
               SET @見積CHARGE通貨単位CD9    = @out_CHARGE通貨単位CD
               SET @見積CHARGE単位CD9        = @out_CHARGE単位CD
               SET @見積CHARGE単価9          = @out_CHARGE単価
             END
           END

           IF    (@見積CHARGECD10 IS NOT NULL AND  @見積CHARGECD10 <>'') 
           BEGIN
             EXEC SP_AIT_GET_SIIRE_SURCHARGE @UPD仕入管理NO,@見積CHARGECD10,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
               SET @見積CHARGE通貨単位CD10    = @out_CHARGE通貨単位CD
               SET @見積CHARGE単位CD10        = @out_CHARGE単位CD
               SET @見積CHARGE単価10          = @out_CHARGE単価

             END
           END

           IF    (@見積CHARGECD11 IS NOT NULL AND  @見積CHARGECD11 <>'' )
           BEGIN
             EXEC SP_AIT_GET_SIIRE_SURCHARGE @UPD仕入管理NO,@見積CHARGECD11,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
               SET @見積CHARGE通貨単位CD11    = @out_CHARGE通貨単位CD
               SET @見積CHARGE単位CD11        = @out_CHARGE単位CD
               SET @見積CHARGE単価11          = @out_CHARGE単価
             END
           END

           IF    (@見積CHARGECD12 IS NOT NULL AND  @見積CHARGECD12 <>'' )
           BEGIN
             EXEC SP_AIT_GET_SIIRE_SURCHARGE @UPD仕入管理NO,@見積CHARGECD12,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
               SET @見積CHARGE通貨単位CD12    = @out_CHARGE通貨単位CD
               SET @見積CHARGE単位CD12        = @out_CHARGE単位CD
               SET @見積CHARGE単価12          = @out_CHARGE単価
             END
           END

           IF    (@見積CHARGECD13 IS NOT NULL AND  @見積CHARGECD13 <>'' )
           BEGIN
             EXEC SP_AIT_GET_SIIRE_SURCHARGE @UPD仕入管理NO,@見積CHARGECD13,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
               SET @見積CHARGE通貨単位CD13    = @out_CHARGE通貨単位CD
               SET @見積CHARGE単位CD13        = @out_CHARGE単位CD
               SET @見積CHARGE単価13          = @out_CHARGE単価
             END
           END

           IF    (@見積CHARGECD14 IS NOT NULL AND  @見積CHARGECD14 <>'' )
           BEGIN
             EXEC SP_AIT_GET_SIIRE_SURCHARGE @UPD仕入管理NO,@見積CHARGECD14,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
               SET @見積CHARGE通貨単位CD14    = @out_CHARGE通貨単位CD
               SET @見積CHARGE単位CD14        = @out_CHARGE単位CD
               SET @見積CHARGE単価14          = @out_CHARGE単価
             END
           END

           IF    (@見積CHARGECD15 IS NOT NULL AND  @見積CHARGECD15 <>'' )
           BEGIN
             EXEC SP_AIT_GET_SIIRE_SURCHARGE @UPD仕入管理NO,@見積CHARGECD15,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
               SET @見積CHARGE通貨単位CD15    = @out_CHARGE通貨単位CD
               SET @見積CHARGE単位CD15        = @out_CHARGE単位CD
               SET @見積CHARGE単価15          = @out_CHARGE単価
             END
           END

           IF    (@見積CHARGECD16 IS NOT NULL AND  @見積CHARGECD16 <>'' )
           BEGIN
             EXEC SP_AIT_GET_SIIRE_SURCHARGE @UPD仕入管理NO,@見積CHARGECD16,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
               SET @見積CHARGE通貨単位CD16    = @out_CHARGE通貨単位CD
               SET @見積CHARGE単位CD16        = @out_CHARGE単位CD
               SET @見積CHARGE単価16          = @out_CHARGE単価
             END
           END

           IF    (@見積CHARGECD17 IS NOT NULL AND  @見積CHARGECD17 <>'' )
           BEGIN
             EXEC SP_AIT_GET_SIIRE_SURCHARGE @UPD仕入管理NO,@見積CHARGECD17,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
               SET @見積CHARGE通貨単位CD17    = @out_CHARGE通貨単位CD
               SET @見積CHARGE単位CD17        = @out_CHARGE単位CD
               SET @見積CHARGE単価17          = @out_CHARGE単価
             END
           END

           IF    (@見積CHARGECD18 IS NOT NULL AND  @見積CHARGECD18 <>'' )
           BEGIN
             EXEC SP_AIT_GET_SIIRE_SURCHARGE @UPD仕入管理NO,@見積CHARGECD18,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
               SET @見積CHARGE通貨単位CD18    = @out_CHARGE通貨単位CD
               SET @見積CHARGE単位CD18        = @out_CHARGE単位CD
               SET @見積CHARGE単価18          = @out_CHARGE単価
             END
           END

           IF    (@見積CHARGECD19 IS NOT NULL AND  @見積CHARGECD19 <>'' )
           BEGIN
             EXEC SP_AIT_GET_SIIRE_SURCHARGE @UPD仕入管理NO,@見積CHARGECD19,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
               SET @見積CHARGE通貨単位CD19    = @out_CHARGE通貨単位CD
               SET @見積CHARGE単位CD19        = @out_CHARGE単位CD
               SET @見積CHARGE単価19          = @out_CHARGE単価
             END
           END

           IF    (@見積CHARGECD20 IS NOT NULL AND  @見積CHARGECD20 <>'' )
           BEGIN
             EXEC SP_AIT_GET_SIIRE_SURCHARGE @UPD仕入管理NO,@見積CHARGECD20,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
               SET @見積CHARGE通貨単位CD20    = @out_CHARGE通貨単位CD
               SET @見積CHARGE単位CD20        = @out_CHARGE単位CD
               SET @見積CHARGE単価20          = @out_CHARGE単価
             END
           END

         --②-3 仕入情報更新処理

         UPDATE WK_見積明細情報
            SET 管理NO                       = @UPD仕入管理NO
               ,担当者CD                     = @見積担当者CD
               ,処理区分                     = @見積処理区分
               ,成約NO                       = @見積成約NO
               ,成約NO枝番                   = @見積成約NO枝番
               ,成約NO行番                   = @見積成約NO行番
               ,貨物区分                     = @見積貨物区分
               ,契約顧客区分                 = @見積契約顧客区分
               ,請求先CD                     = @見積請求先CD
               ,成約先状況1                  = @見積成約先状況1
               ,成約先状況2                  = @見積成約先状況2
               ,成約先状況3                  = @見積成約先状況3
               ,成約先状況4                  = @見積成約先状況4
               ,成約先状況5                  = @見積成約先状況5
               ,成約先状況6                  = @見積成約先状況6
               ,作業形態CD                   = @見積作業形態CD
               ,荷主CD                       = @見積荷主CD
               ,契約期間開始日               = @見積契約期間開始日
               ,契約期間終了日               = @見積契約期間終了日
               ,発地CD                       = @見積発地CD
               ,船社CD                       = @見積船社CD
               ,ルートCD                     = @見積ルートCD
               ,着地CD                       = @見積着地CD
               ,請求項目CD                   = @見積請求項目CD
               ,請求項目通貨CD               = @見積請求項目通貨CD
               ,請求項目単位CD               = @見積請求項目単位CD
               ,請求項目単価                 = @見積請求項目単価
               ,備考                         = @見積備考
               ,運送形態CD                   = @見積運送形態CD
               ,発地2CD                      = @見積発地2CD
               ,発地2住所                    = @見積発地2住所
               ,着地2CD                      = @見積着地2CD
               ,着地2住所                    = @見積着地2住所
               ,CHARGECD1                    = @見積CHARGECD1
               ,CHARGE通貨単位CD1            = @見積CHARGE通貨単位CD1
               ,CHARGE単位CD1                = @見積CHARGE単位CD1
               ,CHARGE単価1                  = @見積CHARGE単価1
               ,CHARGECD2                    = @見積CHARGECD2
               ,CHARGE通貨単位CD2            = @見積CHARGE通貨単位CD2
               ,CHARGE単位CD2                = @見積CHARGE単位CD2
               ,CHARGE単価2                  = @見積CHARGE単価2
               ,CHARGECD3                    = @見積CHARGECD3
               ,CHARGE通貨単位CD3            = @見積CHARGE通貨単位CD3
               ,CHARGE単位CD3                = @見積CHARGE単位CD3
               ,CHARGE単価3                  = @見積CHARGE単価3
               ,CHARGECD4                    = @見積CHARGECD4
               ,CHARGE通貨単位CD4            = @見積CHARGE通貨単位CD4
               ,CHARGE単位CD4                = @見積CHARGE単位CD4
               ,CHARGE単価4                  = @見積CHARGE単価4
               ,CHARGECD5                    = @見積CHARGECD5
               ,CHARGE通貨単位CD5            = @見積CHARGE通貨単位CD5
               ,CHARGE単位CD5                = @見積CHARGE単位CD5
               ,CHARGE単価5                  = @見積CHARGE単価5
               ,CHARGECD6                    = @見積CHARGECD6
               ,CHARGE通貨単位CD6            = @見積CHARGE通貨単位CD6
               ,CHARGE単位CD6                = @見積CHARGE単位CD6
               ,CHARGE単価6                  = @見積CHARGE単価6
               ,CHARGECD7                    = @見積CHARGECD7
               ,CHARGE通貨単位CD7            = @見積CHARGE通貨単位CD7
               ,CHARGE単位CD7                = @見積CHARGE単位CD7
               ,CHARGE単価7                  = @見積CHARGE単価7
               ,CHARGECD8                    = @見積CHARGECD8
               ,CHARGE通貨単位CD8            = @見積CHARGE通貨単位CD8
               ,CHARGE単位CD8                = @見積CHARGE単位CD8
               ,CHARGE単価8                  = @見積CHARGE単価8
               ,CHARGECD9                    = @見積CHARGECD9
               ,CHARGE通貨単位CD9            = @見積CHARGE通貨単位CD9
               ,CHARGE単位CD9                = @見積CHARGE単位CD9
               ,CHARGE単価9                  = @見積CHARGE単価9
               ,CHARGECD10                   = @見積CHARGECD10
               ,CHARGE通貨単位CD10           = @見積CHARGE通貨単位CD10
               ,CHARGE単位CD10               = @見積CHARGE単位CD10
               ,CHARGE単価10                 = @見積CHARGE単価10
               ,CHARGECD11                   = @見積CHARGECD11
               ,CHARGE通貨単位CD11           = @見積CHARGE通貨単位CD11
               ,CHARGE単位CD11               = @見積CHARGE単位CD11
               ,CHARGE単価11                 = @見積CHARGE単価11
               ,CHARGECD12                   = @見積CHARGECD12
               ,CHARGE通貨単位CD12           = @見積CHARGE通貨単位CD12
               ,CHARGE単位CD12               = @見積CHARGE単位CD12
               ,CHARGE単価12                 = @見積CHARGE単価12
               ,CHARGECD13                   = @見積CHARGECD13
               ,CHARGE通貨単位CD13           = @見積CHARGE通貨単位CD13
               ,CHARGE単位CD13               = @見積CHARGE単位CD13
               ,CHARGE単価13                 = @見積CHARGE単価13
               ,CHARGECD14                   = @見積CHARGECD14
               ,CHARGE通貨単位CD14           = @見積CHARGE通貨単位CD14
               ,CHARGE単位CD14               = @見積CHARGE単位CD14
               ,CHARGE単価14                 = @見積CHARGE単価14
               ,CHARGECD15                   = @見積CHARGECD15
               ,CHARGE通貨単位CD15           = @見積CHARGE通貨単位CD15
               ,CHARGE単位CD15               = @見積CHARGE単位CD15
               ,CHARGE単価15                 = @見積CHARGE単価15
               ,CHARGECD16                   = @見積CHARGECD16
               ,CHARGE通貨単位CD16           = @見積CHARGE通貨単位CD16
               ,CHARGE単位CD16               = @見積CHARGE単位CD16
               ,CHARGE単価16                 = @見積CHARGE単価16
               ,CHARGECD17                   = @見積CHARGECD17
               ,CHARGE通貨単位CD17           = @見積CHARGE通貨単位CD17
               ,CHARGE単位CD17               = @見積CHARGE単位CD17
               ,CHARGE単価17                 = @見積CHARGE単価17
               ,CHARGECD18                   = @見積CHARGECD18
               ,CHARGE通貨単位CD18           = @見積CHARGE通貨単位CD18
               ,CHARGE単位CD18               = @見積CHARGE単位CD18
               ,CHARGE単価18                 = @見積CHARGE単価18
               ,CHARGECD19                   = @見積CHARGECD19
               ,CHARGE通貨単位CD19           = @見積CHARGE通貨単位CD19
               ,CHARGE単位CD19               = @見積CHARGE単位CD19
               ,CHARGE単価19                 = @見積CHARGE単価19
               ,CHARGECD20                   = @見積CHARGECD20
               ,CHARGE通貨単位CD20           = @見積CHARGE通貨単位CD20
               ,CHARGE単位CD20               = @見積CHARGE単位CD20
               ,CHARGE単価20                 = @見積CHARGE単価20
               ,TTS通貨CD                    = @見積TTS通貨CD
               ,TTS単価                      = @見積TTS単価
               ,BASEFREIGHT通貨CD            = @見積BASEFREIGHT通貨CD
               ,BASEFREIGHT単価              = @見積BASEFREIGHT単価
               ,GRI通貨CD                    = @見積GRI通貨CD
               ,GRI単価                      = @見積GRI単価
               ,FREETIME                     = @見積FREETIME
               ,FREETIME備考                 = @見積FREETIME備考
               ,合計概算                     = @見積合計概算
               ,粗利                         = @見積粗利
               ,粗利率                       = @見積粗利率
               ,サーチャージ改定日           = @見積サーチャージ改定日
               ,D_O_CHARGECD                 = @見積D_O_CHARGECD
               ,D_O_CHARGE通貨単位CD         = @見積D_O_CHARGE通貨単位CD
               ,D_O_CHARGE単位CD             = @見積D_O_CHARGE単位CD
               ,D_O_CHARGE単価               = @見積D_O_CHARGE単価
--               ,連携状態FLG                  = @見積連携状態FLG
               ,連携状態FLG                  = '0'   -- 2024/09/27 複写時は連携状態FLGは0に
               ,並び順_契約期間開始日        = @見積並び順_契約期間開始日
               ,並び順_契約期間終了日        = @見積並び順_契約期間終了日
               ,並び順_発地CD                = @見積並び順_発地CD
               ,並び順_船社CD                = @見積並び順_船社CD
               ,並び順_ルートCD              = @見積並び順_ルートCD
               ,並び順_着地CD                = @見積並び順_着地CD
               ,並び順_FREETIME              = @見積並び順_FREETIME
               ,並び順_請求項目単位CD        = @見積並び順_請求項目単位CD
               ,FAKフラグ                    = @見積FAKフラグ

    --            UpdUserID
               ,UpdPgmID                     = 'SP_AIT_WK_MITUMORI_MEISAI_UPDATE_FUKUSHA'
               ,UpdDatetime                  =getdate()
          WHERE WK_管理NO= @WK_管理NO
            AND 仕入売価 = '仕入'
            AND 使用ユーザ = @in_CreateUserID
            AND 管理NO = @見積管理NO;

/*売価の管理番号も更新するように修正 2024/10/01 NOMOTO-S */
          UPDATE WK_見積明細情報
             SET 管理NO  = @UPD仕入管理NO
           WHERE WK_管理NO= @WK_管理NO
             AND 仕入売価 = '売価タリフ'
             AND 管理NO = @見積管理NO;
/*売価の管理番号も更新するように修正 2024/10/01 NOMOTO-E */



         END  --IFの終わりのEnd

       ELSE
         BEGIN
           UPDATE WK_見積明細情報
              SET 連携状態FLG = '0'
                 ,UpdPgmID       = 'SP_AIT_WK_MITUMORI_MEISAI_UPDATE_FUKUSHA'
                 ,UpdDatetime     = getdate()
            WHERE WK_管理NO= @WK_管理NO
              AND 仕入売価 = '仕入'
              AND 使用ユーザ = @in_CreateUserID
              AND 管理NO = @見積管理NO;
         END



        FETCH NEXT FROM cur
         INTO 
             @見積WK_管理NO
            ,@見積使用ユーザ
            ,@見積仕入売価
            ,@見積管理NO
            ,@見積担当者CD
            ,@見積処理区分
            ,@見積成約NO
            ,@見積成約NO枝番
            ,@見積成約NO行番
            ,@見積貨物区分
            ,@見積契約顧客区分
            ,@見積請求先CD
            ,@見積成約先状況1
            ,@見積成約先状況2
            ,@見積成約先状況3
            ,@見積成約先状況4
            ,@見積成約先状況5
            ,@見積成約先状況6
            ,@見積作業形態CD
            ,@見積荷主CD
            ,@見積契約期間開始日
            ,@見積契約期間終了日
            ,@見積発地CD
            ,@見積船社CD
            ,@見積ルートCD
            ,@見積着地CD
            ,@見積請求項目CD
            ,@見積請求項目通貨CD
            ,@見積請求項目単位CD
            ,@見積請求項目単価
            ,@見積備考
            ,@見積運送形態CD
            ,@見積発地2CD
            ,@見積発地2住所
            ,@見積着地2CD
            ,@見積着地2住所
            ,@見積CHARGECD1
            ,@見積CHARGE通貨単位CD1
            ,@見積CHARGE単位CD1
            ,@見積CHARGE単価1
            ,@見積CHARGECD2
            ,@見積CHARGE通貨単位CD2
            ,@見積CHARGE単位CD2
            ,@見積CHARGE単価2
            ,@見積CHARGECD3
            ,@見積CHARGE通貨単位CD3
            ,@見積CHARGE単位CD3
            ,@見積CHARGE単価3
            ,@見積CHARGECD4
            ,@見積CHARGE通貨単位CD4
            ,@見積CHARGE単位CD4
            ,@見積CHARGE単価4
            ,@見積CHARGECD5
            ,@見積CHARGE通貨単位CD5
            ,@見積CHARGE単位CD5
            ,@見積CHARGE単価5
            ,@見積CHARGECD6
            ,@見積CHARGE通貨単位CD6
            ,@見積CHARGE単位CD6
            ,@見積CHARGE単価6
            ,@見積CHARGECD7
            ,@見積CHARGE通貨単位CD7
            ,@見積CHARGE単位CD7
            ,@見積CHARGE単価7
            ,@見積CHARGECD8
            ,@見積CHARGE通貨単位CD8
            ,@見積CHARGE単位CD8
            ,@見積CHARGE単価8
            ,@見積CHARGECD9
            ,@見積CHARGE通貨単位CD9
            ,@見積CHARGE単位CD9
            ,@見積CHARGE単価9
            ,@見積CHARGECD10
            ,@見積CHARGE通貨単位CD10
            ,@見積CHARGE単位CD10
            ,@見積CHARGE単価10
            ,@見積CHARGECD11
            ,@見積CHARGE通貨単位CD11
            ,@見積CHARGE単位CD11
            ,@見積CHARGE単価11
            ,@見積CHARGECD12
            ,@見積CHARGE通貨単位CD12
            ,@見積CHARGE単位CD12
            ,@見積CHARGE単価12
            ,@見積CHARGECD13
            ,@見積CHARGE通貨単位CD13
            ,@見積CHARGE単位CD13
            ,@見積CHARGE単価13
            ,@見積CHARGECD14
            ,@見積CHARGE通貨単位CD14
            ,@見積CHARGE単位CD14
            ,@見積CHARGE単価14
            ,@見積CHARGECD15
            ,@見積CHARGE通貨単位CD15
            ,@見積CHARGE単位CD15
            ,@見積CHARGE単価15
            ,@見積CHARGECD16
            ,@見積CHARGE通貨単位CD16
            ,@見積CHARGE単位CD16
            ,@見積CHARGE単価16
            ,@見積CHARGECD17
            ,@見積CHARGE通貨単位CD17
            ,@見積CHARGE単位CD17
            ,@見積CHARGE単価17
            ,@見積CHARGECD18
            ,@見積CHARGE通貨単位CD18
            ,@見積CHARGE単位CD18
            ,@見積CHARGE単価18
            ,@見積CHARGECD19
            ,@見積CHARGE通貨単位CD19
            ,@見積CHARGE単位CD19
            ,@見積CHARGE単価19
            ,@見積CHARGECD20
            ,@見積CHARGE通貨単位CD20
            ,@見積CHARGE単位CD20
            ,@見積CHARGE単価20
            ,@見積TTS通貨CD
            ,@見積TTS単価
            ,@見積BASEFREIGHT通貨CD
            ,@見積BASEFREIGHT単価
            ,@見積GRI通貨CD
            ,@見積GRI単価
            ,@見積FREETIME
            ,@見積FREETIME備考
            ,@見積合計概算
            ,@見積粗利
            ,@見積粗利率
            ,@見積サーチャージ改定日
            ,@見積D_O_CHARGECD
            ,@見積D_O_CHARGE通貨単位CD
            ,@見積D_O_CHARGE単位CD
            ,@見積D_O_CHARGE単価
            ,@見積連携状態FLG
            ,@見積並び順_契約期間開始日
            ,@見積並び順_契約期間終了日
            ,@見積並び順_発地CD
            ,@見積並び順_船社CD
            ,@見積並び順_ルートCD
            ,@見積並び順_着地CD
            ,@見積並び順_FREETIME
            ,@見積並び順_請求項目単位CD
            ,@見積FAKフラグ
		    ,@見積Freight区分  -- Freight区分を更新条件に追加 2025.07.31
       END
       CLOSE cur;
       DEALLOCATE cur;

  ----------------ここから売価更新処理----------------

       --③WK_管理NOよりWK_見積明細情報取得(売価)
      -- カーソル宣言
      DECLARE curBaika CURSOR
        LOCAL FAST_FORWARD 
      FOR
        SELECT 
               WK_管理NO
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
			  ,Freight区分  -- Freight区分を更新条件に追加 2025.07.31
			  --売価更新処理を追加 2025/11/27 Totec-S
			  ,売価_CHARGE単価01
			  ,売価_CHARGE単価02
			  ,売価_CHARGE単価03
			  ,売価_CHARGE単価04
			  ,売価_CHARGE単価05
			  ,売価_CHARGE単価06
			  ,売価_CHARGE単価07
			  ,売価_CHARGE単価08
			  ,売価_CHARGE単価09
			  ,売価_CHARGE単価10
			  ,売価_CHARGE単価11
			  ,売価_CHARGE単価12
			  ,売価_CHARGE単価13
			  ,売価_CHARGE単価14
			  ,売価_CHARGE単価15
			  ,売価_CHARGE単価16
			  ,売価_CHARGE単価17
			  ,売価_CHARGE単価18
			  ,売価_CHARGE単価19
			  ,売価_CHARGE単価20
			  ,売価_GRI単価
			  ,売価_BASEFREIGHT単価
			  --売価更新処理を追加 2025/11/27 Totec-E
          FROM WK_見積明細情報 A
         WHERE A.WK_管理NO= @WK_管理NO
           AND A.仕入売価 = '売価タリフ'
      ORDER BY 管理NO;


        OPEN curBaika;
        -- 先頭レコード読み込み
        FETCH NEXT FROM curBaika
         INTO 
             @見積WK_管理NO
            ,@見積使用ユーザ
            ,@見積仕入売価
            ,@見積管理NO
            ,@見積担当者CD
            ,@見積処理区分
            ,@見積成約NO
            ,@見積成約NO枝番
            ,@見積成約NO行番
            ,@見積貨物区分
            ,@見積契約顧客区分
            ,@見積請求先CD
            ,@見積成約先状況1
            ,@見積成約先状況2
            ,@見積成約先状況3
            ,@見積成約先状況4
            ,@見積成約先状況5
            ,@見積成約先状況6
            ,@見積作業形態CD
            ,@見積荷主CD
            ,@見積契約期間開始日
            ,@見積契約期間終了日
            ,@見積発地CD
            ,@見積船社CD
            ,@見積ルートCD
            ,@見積着地CD
            ,@見積請求項目CD
            ,@見積請求項目通貨CD
            ,@見積請求項目単位CD
            ,@見積請求項目単価
            ,@見積備考
            ,@見積運送形態CD
            ,@見積発地2CD
            ,@見積発地2住所
            ,@見積着地2CD
            ,@見積着地2住所
            ,@見積CHARGECD1
            ,@見積CHARGE通貨単位CD1
            ,@見積CHARGE単位CD1
            ,@見積CHARGE単価1
            ,@見積CHARGECD2
            ,@見積CHARGE通貨単位CD2
            ,@見積CHARGE単位CD2
            ,@見積CHARGE単価2
            ,@見積CHARGECD3
            ,@見積CHARGE通貨単位CD3
            ,@見積CHARGE単位CD3
            ,@見積CHARGE単価3
            ,@見積CHARGECD4
            ,@見積CHARGE通貨単位CD4
            ,@見積CHARGE単位CD4
            ,@見積CHARGE単価4
            ,@見積CHARGECD5
            ,@見積CHARGE通貨単位CD5
            ,@見積CHARGE単位CD5
            ,@見積CHARGE単価5
            ,@見積CHARGECD6
            ,@見積CHARGE通貨単位CD6
            ,@見積CHARGE単位CD6
            ,@見積CHARGE単価6
            ,@見積CHARGECD7
            ,@見積CHARGE通貨単位CD7
            ,@見積CHARGE単位CD7
            ,@見積CHARGE単価7
            ,@見積CHARGECD8
            ,@見積CHARGE通貨単位CD8
            ,@見積CHARGE単位CD8
            ,@見積CHARGE単価8
            ,@見積CHARGECD9
            ,@見積CHARGE通貨単位CD9
            ,@見積CHARGE単位CD9
            ,@見積CHARGE単価9
            ,@見積CHARGECD10
            ,@見積CHARGE通貨単位CD10
            ,@見積CHARGE単位CD10
            ,@見積CHARGE単価10
            ,@見積CHARGECD11
            ,@見積CHARGE通貨単位CD11
            ,@見積CHARGE単位CD11
            ,@見積CHARGE単価11
            ,@見積CHARGECD12
            ,@見積CHARGE通貨単位CD12
            ,@見積CHARGE単位CD12
            ,@見積CHARGE単価12
            ,@見積CHARGECD13
            ,@見積CHARGE通貨単位CD13
            ,@見積CHARGE単位CD13
            ,@見積CHARGE単価13
            ,@見積CHARGECD14
            ,@見積CHARGE通貨単位CD14
            ,@見積CHARGE単位CD14
            ,@見積CHARGE単価14
            ,@見積CHARGECD15
            ,@見積CHARGE通貨単位CD15
            ,@見積CHARGE単位CD15
            ,@見積CHARGE単価15
            ,@見積CHARGECD16
            ,@見積CHARGE通貨単位CD16
            ,@見積CHARGE単位CD16
            ,@見積CHARGE単価16
            ,@見積CHARGECD17
            ,@見積CHARGE通貨単位CD17
            ,@見積CHARGE単位CD17
            ,@見積CHARGE単価17
            ,@見積CHARGECD18
            ,@見積CHARGE通貨単位CD18
            ,@見積CHARGE単位CD18
            ,@見積CHARGE単価18
            ,@見積CHARGECD19
            ,@見積CHARGE通貨単位CD19
            ,@見積CHARGE単位CD19
            ,@見積CHARGE単価19
            ,@見積CHARGECD20
            ,@見積CHARGE通貨単位CD20
            ,@見積CHARGE単位CD20
            ,@見積CHARGE単価20
            ,@見積TTS通貨CD
            ,@見積TTS単価
            ,@見積BASEFREIGHT通貨CD
            ,@見積BASEFREIGHT単価
            ,@見積GRI通貨CD
            ,@見積GRI単価
            ,@見積FREETIME
            ,@見積FREETIME備考
            ,@見積合計概算
            ,@見積粗利
            ,@見積粗利率
            ,@見積サーチャージ改定日
            ,@見積D_O_CHARGECD
            ,@見積D_O_CHARGE通貨単位CD
            ,@見積D_O_CHARGE単位CD
            ,@見積D_O_CHARGE単価
            ,@見積連携状態FLG
            ,@見積並び順_契約期間開始日
            ,@見積並び順_契約期間終了日
            ,@見積並び順_発地CD
            ,@見積並び順_船社CD
            ,@見積並び順_ルートCD
            ,@見積並び順_着地CD
            ,@見積並び順_FREETIME
            ,@見積並び順_請求項目単位CD
            ,@見積FAKフラグ
		    ,@見積Freight区分  -- Freight区分を更新条件に追加 2025.07.31
			--売価更新処理を追加 2025/11/27 Totec-S
			,@売価CHARGE単価1
			,@売価CHARGE単価2
			,@売価CHARGE単価3
			,@売価CHARGE単価4
			,@売価CHARGE単価5
			,@売価CHARGE単価6
			,@売価CHARGE単価7
			,@売価CHARGE単価8
			,@売価CHARGE単価9
			,@売価CHARGE単価10
			,@売価CHARGE単価11
			,@売価CHARGE単価12
			,@売価CHARGE単価13
			,@売価CHARGE単価14
			,@売価CHARGE単価15
			,@売価CHARGE単価16
			,@売価CHARGE単価17
			,@売価CHARGE単価18
			,@売価CHARGE単価19
			,@売価CHARGE単価20
			,@売価BASEFREIGHT単価
			,@売価GRI単価
			--売価更新処理を追加 2025/11/27 Totec-E
       --④-1 CHARGECD CHARGE通貨単位CD 共にnullでなければストアドコールしKeyコードから金額取得
       --④-2 Keyから取得先（更新後）の仕入の管理NOを取得
       --④-3 SURCHARGE1～SURCHARGE20(②で取得した仕入の管理NOとSurchargeCdで参照する)

       -- 売価ない場合は処理を抜ける(Namedの場合等)
       WHILE @@FETCH_STATUS = 0
       BEGIN

         SET @UPD売価管理NO = NULL;
       --NamedとFAKで処理分岐及び条件にFreeTimeを追加 2024/09/02 Nomoto-S

         SELECT TOP 1
                @UPD売価管理NO = 管理NO
           FROM T_売価情報  T_売価
          WHERE T_売価.ルートCD    = @見積ルートCD
            AND T_売価.船社CD      = @見積船社CD
            AND T_売価.発地CD      = @見積発地CD
            AND T_売価.着地CD      = @見積着地CD
            AND T_売価.作業形態CD  = @見積作業形態CD
            AND T_売価.原価項目単位CD  = @見積請求項目単位CD
/* 最新仕入取得処理からFREETIMEを除外 2024/10/01 NOMOTO-S */
--            AND ISNULL(T_売価.FREETIME,'') = IIF(@見積FREETIME IS NULL, ISNULL(T_売価.FREETIME,'') ,@見積FREETIME)
/* 最新仕入取得処理からFREETIMEを除外 2024/10/01 NOMOTO-E */
		    --　Freight区分を条件に追加 2025.07.31　▽
            AND T_売価.Freight区分 = @見積Freight区分
		    --　Freight区分を条件に追加 2025.07.31　△

       --NamedとFAKで処理分岐 2024/11/15- Nomoto-S
--            AND T_売価.請求先CD    = @見積請求先CD 
            AND T_売価.請求先CD    = (SELECT 請求先CD FROM T_仕入情報 WHERE 管理NO =@見積管理NO)
       --NamedとFAKで処理分岐 2024/11/15- Nomoto-E

       ORDER BY 契約期間終了日 DESC
              , 契約期間開始日 DESC;

       --NamedとFAKで処理分岐及び条件にFreeTimeを追加 2024/09/02 Nomoto-E
       
         IF @UPD売価管理NO IS NOT NULL 

         --売価の海上運賃を更新しないのは仕様

           BEGIN
           --2024/09/05 契約期間開始日、契約期間終了日を更新するように修正 Nomoto-S
             SELECT  @見積契約期間開始日 =   契約期間開始日
                    ,@見積契約期間終了日 =   契約期間終了日
					--FREETIMEを更新対象に追加 2025.06.06 ▽
                    ,@見積FREETIME		  =   FREETIME
                    ,@見積FREETIME備考	  =   FREETIME備考
                    ,@見積並び順_FREETIME =   FREETIME
					--FREETIMEを更新対象に追加 2025.06.06 △
					--売価更新処理を追加 2025/11/27 Totec-S  ※比較元変更（売価⇒仕入）
					--,@売価BASEFREIGHT単価 = BASEFREIGHT単価
					--,@売価GRI単価 = GRI単価
					--売価更新処理を追加 2025/11/27 Totec-E  ※比較元変更（売価⇒仕入）
               FROM T_売価情報
              WHERE 管理NO = @UPD売価管理NO ;
           --2024/09/05 契約期間開始日、契約期間終了日を更新するように修正 Nomoto-E

		   --売価更新処理を追加 2025/11/27 Totec-S　※比較元変更（売価⇒仕入）
			-- サーチャージャー毎のCDと単価の保持用テーブル
			DECLARE @TankaItems TABLE (
				項目名      sysname,
				CD          nvarchar(4),
				単価        decimal(12,0)
			);

			--前回行の仕入情報を取得（なければ現在行）
			WITH T_BAIKA AS (
			SELECT TOP (1) *
			FROM T_仕入情報 AS TB
			WHERE TB.ルートCD       = @見積ルートCD
			  AND TB.船社CD         = @見積船社CD
			  AND TB.発地CD         = @見積発地CD
			  AND TB.着地CD         = @見積着地CD
			  AND TB.原価項目単位CD = @見積請求項目単位CD
			  AND TB.作業形態CD     = @見積作業形態CD
			  AND TB.請求先CD       = (SELECT 請求先CD FROM T_仕入情報 WHERE 管理NO = @見積管理NO)
			  AND TB.契約期間終了日 <= @見積契約期間終了日
			  AND TB.Freight区分	= @見積Freight区分
			ORDER BY
			  CASE WHEN TB.契約期間終了日 < @見積契約期間終了日 THEN 0 ELSE 1 END,  -- 直前を優先
			  TB.契約期間終了日 DESC
			)

			INSERT INTO @TankaItems (項目名, CD, 単価)
			SELECT V.項目名, V.CD, V.単価
			FROM T_BAIKA TB
			CROSS APPLY (
				VALUES
					('DOCFEE',   TB.DOCFEECD,    TB.DOCFEE単価)
                  , ('DOCFEE※', TB.[DOCFEE※CD], TB.[DOCFEE※単価])
                  , ('THC',      TB.THCCD,       TB.THC単価)
                  , ('LSS',      TB.LSSCD,       TB.LSS単価)
                  , ('FAF',      TB.FAFCD,       TB.FAF単価)
                  , ('YAS',      TB.YASCD,       TB.YAS単価)
                  , ('EBS',      TB.EBSCD,       TB.EBS単価)
                  , ('CIC',      TB.CICCD,       TB.CIC単価)
                  , ('EMC',      TB.EMCCD,       TB.EMC単価)
                  , ('PCS',      TB.PCSCD,       TB.PCS単価)
                  , ('OBS',      TB.OBSCD,       TB.OBS単価)
                  , ('PSF',      TB.PSFCD,       TB.PSF単価)
                  , ('PSS',      TB.PSSCD,       TB.PSS単価)
                  , ('SEALFEE',  TB.SEALFEECD,   TB.SEALFEE単価)
                  , ('CML',      TB.CMLCD,       TB.CML単価)
                  , ('AMS',      TB.AMSCD,       TB.AMS単価)
                  , ('EFF',      TB.EFFCD,       TB.EFF単価)
                  , ('CAF',      TB.CAFCD,       TB.CAF単価)
                  , ('CRC',      TB.CRCCD,       TB.CRC単価)
                  , ('T_S',      TB.T_SCD,       TB.T_S単価)
                  , ('ADDITIONAL', TB.ADDITIONALCD, TB.ADDITIONAL単価)
                  , ('HDS',      TB.HDSCD,       TB.HDS単価)
                  , ('D_O交換費用※', TB.[D_O交換費用※CD], TB.[D_O交換費用※単価])
                  , ('EMC※',    TB.[EMC※CD],    TB.[EMC※単価])
                  , ('FAF_YAS_EBS', TB.FAF_YAS_EBSCD, TB.FAF_YAS_EBS単価)
                  , ('SPCG',     TB.SPCGCD,      TB.SPCG単価)
                  , ('予備4',    TB.予備4CD,     TB.予備4単価)
                  , ('予備5',    TB.予備5CD,     TB.予備5単価)
                  , ('予備6',    TB.予備6CD,     TB.予備6単価)
                  , ('予備7',    TB.予備7CD,     TB.予備7単価)
                  , ('予備8',    TB.予備8CD,     TB.予備8単価)
                  , ('予備9',    TB.予備9CD,     TB.予備9単価)
                  , ('予備10',   TB.予備10CD,    TB.予備10単価)
                  , ('予備11',   TB.予備11CD,    TB.予備11単価)
				  , ('BASEFREIGHT',   NULL,    0)
				  , ('GRI',   NULL,    TB.原価項目単価)
			) AS V(項目名, CD, 単価)

			-- BASEFREIGH単価とGRI単価を前回分で上書き
			SELECT TOP(1) @売価BASEFREIGHT単価 = 単価
			FROM @TankaItems
			WHERE 項目名 = N'BASEFREIGHT';
			SELECT TOP(1) @売価GRI単価 = 単価
			FROM @TankaItems
			WHERE 項目名 = N'GRI';
		   --売価更新処理を追加 2025/11/27 Totec-E　※比較元変更（売価⇒仕入）

             --ストアド呼ぶ
           IF    (@見積CHARGECD1 IS NOT NULL AND @見積CHARGECD1 <>'' ) AND  (@見積CHARGE通貨単位CD1 IS NOT NULL AND @見積CHARGE通貨単位CD1 <> '') 
           BEGIN
             EXEC SP_AIT_GET_BAIKA_SURCHARGE @UPD売価管理NO,@見積CHARGECD1,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
                SET @見積CHARGE単価1        = @out_CHARGE単価
				--売価更新処理を追加 2025/11/27 Totec
				SELECT @売価CHARGE単価1     = CAST(単価 AS DECIMAL(12,0)) FROM @TankaItems WHERE CD = @見積CHARGECD1
             END
           END

           IF    (@見積CHARGECD2 IS NOT NULL AND @見積CHARGECD2 <>'' ) AND  (@見積CHARGE通貨単位CD2 IS NOT NULL AND @見積CHARGE通貨単位CD2 <> '') 
           BEGIN
             EXEC SP_AIT_GET_BAIKA_SURCHARGE @UPD売価管理NO,@見積CHARGECD2,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
                SET @見積CHARGE単価2        = @out_CHARGE単価
				--売価更新処理を追加 2025/11/27 Totec
				SELECT @売価CHARGE単価2     = CAST(単価 AS DECIMAL(12,0)) FROM @TankaItems WHERE CD = @見積CHARGECD2
             END
           END

           IF    (@見積CHARGECD3 IS NOT NULL AND @見積CHARGECD3 <>'' ) AND  (@見積CHARGE通貨単位CD3 IS NOT NULL AND @見積CHARGE通貨単位CD3 <> '') 
           BEGIN
             EXEC SP_AIT_GET_BAIKA_SURCHARGE @UPD売価管理NO,@見積CHARGECD3,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
                SET @見積CHARGE単価3        = @out_CHARGE単価
				--売価更新処理を追加 2025/11/27 Totec
				SELECT @売価CHARGE単価3     = CAST(単価 AS DECIMAL(12,0)) FROM @TankaItems WHERE CD = @見積CHARGECD3
             END
           END

           IF    (@見積CHARGECD4 IS NOT NULL AND @見積CHARGECD4 <>'' ) AND  (@見積CHARGE通貨単位CD4 IS NOT NULL AND @見積CHARGE通貨単位CD4 <> '') 
           BEGIN
             EXEC SP_AIT_GET_BAIKA_SURCHARGE @UPD売価管理NO,@見積CHARGECD4,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
                SET @見積CHARGE単価4        = @out_CHARGE単価
				--売価更新処理を追加 2025/11/27 Totec
				SELECT @売価CHARGE単価4     = CAST(単価 AS DECIMAL(12,0)) FROM @TankaItems WHERE CD = @見積CHARGECD4
             END
           END

           IF    (@見積CHARGECD5 IS NOT NULL AND @見積CHARGECD5 <>'' ) AND  (@見積CHARGE通貨単位CD5 IS NOT NULL AND @見積CHARGE通貨単位CD5 <> '') 
           BEGIN
             EXEC SP_AIT_GET_BAIKA_SURCHARGE @UPD売価管理NO,@見積CHARGECD5,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
                SET @見積CHARGE単価5        = @out_CHARGE単価
				--売価更新処理を追加 2025/11/27 Totec
				SELECT @売価CHARGE単価5     = CAST(単価 AS DECIMAL(12,0)) FROM @TankaItems WHERE CD = @見積CHARGECD5
             END
           END

           IF    (@見積CHARGECD6 IS NOT NULL AND @見積CHARGECD6 <>'' ) AND  (@見積CHARGE通貨単位CD6 IS NOT NULL AND @見積CHARGE通貨単位CD6 <> '') 
           BEGIN
             EXEC SP_AIT_GET_BAIKA_SURCHARGE @UPD売価管理NO,@見積CHARGECD6,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
                SET @見積CHARGE単価6        = @out_CHARGE単価
				--売価更新処理を追加 2025/11/27 Totec
				SELECT @売価CHARGE単価6     = CAST(単価 AS DECIMAL(12,0)) FROM @TankaItems WHERE CD = @見積CHARGECD6
             END
           END

           IF    (@見積CHARGECD7 IS NOT NULL AND @見積CHARGECD7 <>'' ) AND  (@見積CHARGE通貨単位CD7 IS NOT NULL AND @見積CHARGE通貨単位CD7 <> '') 
           BEGIN
             EXEC SP_AIT_GET_BAIKA_SURCHARGE @UPD売価管理NO,@見積CHARGECD7,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
                SET @見積CHARGE単価7        = @out_CHARGE単価
				--売価更新処理を追加 2025/11/27 Totec
				SELECT @売価CHARGE単価7     = CAST(単価 AS DECIMAL(12,0)) FROM @TankaItems WHERE CD = @見積CHARGECD7
             END
           END

           IF    (@見積CHARGECD8 IS NOT NULL AND @見積CHARGECD8 <>'' ) AND  (@見積CHARGE通貨単位CD8 IS NOT NULL AND @見積CHARGE通貨単位CD8 <> '') 
           BEGIN
             EXEC SP_AIT_GET_BAIKA_SURCHARGE @UPD売価管理NO,@見積CHARGECD8,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
                SET @見積CHARGE単価8        = @out_CHARGE単価
				--売価更新処理を追加 2025/11/27 Totec
				SELECT @売価CHARGE単価8     = CAST(単価 AS DECIMAL(12,0)) FROM @TankaItems WHERE CD = @見積CHARGECD8
             END
           END

           IF    (@見積CHARGECD9 IS NOT NULL AND @見積CHARGECD9 <>'' ) AND  (@見積CHARGE通貨単位CD9 IS NOT NULL AND @見積CHARGE通貨単位CD9 <> '') 
           BEGIN
             EXEC SP_AIT_GET_BAIKA_SURCHARGE @UPD売価管理NO,@見積CHARGECD9,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
                SET @見積CHARGE単価9        = @out_CHARGE単価
				--売価更新処理を追加 2025/11/27 Totec
				SELECT @売価CHARGE単価9     = CAST(単価 AS DECIMAL(12,0)) FROM @TankaItems WHERE CD = @見積CHARGECD9
             END
           END

           IF    (@見積CHARGECD10 IS NOT NULL AND @見積CHARGECD10 <>'' ) AND  (@見積CHARGE通貨単位CD10 IS NOT NULL AND @見積CHARGE通貨単位CD10 <> '') 
           BEGIN
             EXEC SP_AIT_GET_BAIKA_SURCHARGE @UPD売価管理NO,@見積CHARGECD10,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
                SET @見積CHARGE単価10        = @out_CHARGE単価
				--売価更新処理を追加 2025/11/27 Totec
				SELECT @売価CHARGE単価10     = CAST(単価 AS DECIMAL(12,0)) FROM @TankaItems WHERE CD = @見積CHARGECD10
             END
           END

           IF    (@見積CHARGECD11 IS NOT NULL AND @見積CHARGECD11 <>'' ) AND  (@見積CHARGE通貨単位CD11 IS NOT NULL AND @見積CHARGE通貨単位CD11 <> '') 
           BEGIN
             EXEC SP_AIT_GET_BAIKA_SURCHARGE @UPD売価管理NO,@見積CHARGECD11,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
                SET @見積CHARGE単価11        = @out_CHARGE単価
				--売価更新処理を追加 2025/11/27 Totec
				SELECT @売価CHARGE単価11     = CAST(単価 AS DECIMAL(12,0)) FROM @TankaItems WHERE CD = @見積CHARGECD11
             END
           END

           IF    (@見積CHARGECD12 IS NOT NULL AND @見積CHARGECD12 <>'' ) AND  (@見積CHARGE通貨単位CD12 IS NOT NULL AND @見積CHARGE通貨単位CD12 <> '') 
           BEGIN
             EXEC SP_AIT_GET_BAIKA_SURCHARGE @UPD売価管理NO,@見積CHARGECD12,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
                SET @見積CHARGE単価12        = @out_CHARGE単価
				--売価更新処理を追加 2025/11/27 Totec
				SELECT @売価CHARGE単価12     = CAST(単価 AS DECIMAL(12,0)) FROM @TankaItems WHERE CD = @見積CHARGECD12
             END
           END

           IF    (@見積CHARGECD13 IS NOT NULL AND @見積CHARGECD13 <>'' ) AND  (@見積CHARGE通貨単位CD13 IS NOT NULL AND @見積CHARGE通貨単位CD13 <> '') 
           BEGIN
             EXEC SP_AIT_GET_BAIKA_SURCHARGE @UPD売価管理NO,@見積CHARGECD13,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
                SET @見積CHARGE単価13        = @out_CHARGE単価
				--売価更新処理を追加 2025/11/27 Totec
				SELECT @売価CHARGE単価13     = CAST(単価 AS DECIMAL(12,0)) FROM @TankaItems WHERE CD = @見積CHARGECD13
             END
           END

           IF    (@見積CHARGECD14 IS NOT NULL AND @見積CHARGECD14 <>'' ) AND  (@見積CHARGE通貨単位CD14 IS NOT NULL AND @見積CHARGE通貨単位CD14 <> '') 
           BEGIN
             EXEC SP_AIT_GET_BAIKA_SURCHARGE @UPD売価管理NO,@見積CHARGECD14,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
                SET @見積CHARGE単価14        = @out_CHARGE単価
				--売価更新処理を追加 2025/11/27 Totec
				SELECT @売価CHARGE単価14     = CAST(単価 AS DECIMAL(12,0)) FROM @TankaItems WHERE CD = @見積CHARGECD14
             END
           END

           IF    (@見積CHARGECD15 IS NOT NULL AND @見積CHARGECD15 <>'' ) AND  (@見積CHARGE通貨単位CD15 IS NOT NULL AND @見積CHARGE通貨単位CD15 <> '') 
           BEGIN
             EXEC SP_AIT_GET_BAIKA_SURCHARGE @UPD売価管理NO,@見積CHARGECD15,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
                SET @見積CHARGE単価15        = @out_CHARGE単価
				--売価更新処理を追加 2025/11/27 Totec
				SELECT @売価CHARGE単価15     = CAST(単価 AS DECIMAL(12,0)) FROM @TankaItems WHERE CD = @見積CHARGECD15
             END
           END

           IF    (@見積CHARGECD16 IS NOT NULL AND @見積CHARGECD16 <>'' ) AND  (@見積CHARGE通貨単位CD16 IS NOT NULL AND @見積CHARGE通貨単位CD16 <> '') 
           BEGIN
             EXEC SP_AIT_GET_BAIKA_SURCHARGE @UPD売価管理NO,@見積CHARGECD16,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
                SET @見積CHARGE単価16        = @out_CHARGE単価
				--売価更新処理を追加 2025/11/27 Totec
				SELECT @売価CHARGE単価16     = CAST(単価 AS DECIMAL(12,0)) FROM @TankaItems WHERE CD = @見積CHARGECD16
             END
           END

           IF    (@見積CHARGECD17 IS NOT NULL AND @見積CHARGECD17 <>'' ) AND  (@見積CHARGE通貨単位CD17 IS NOT NULL AND @見積CHARGE通貨単位CD17 <> '') 
           BEGIN
             EXEC SP_AIT_GET_BAIKA_SURCHARGE @UPD売価管理NO,@見積CHARGECD17,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
                SET @見積CHARGE単価17        = @out_CHARGE単価
				--売価更新処理を追加 2025/11/27 Totec
				SELECT @売価CHARGE単価17     = CAST(単価 AS DECIMAL(12,0)) FROM @TankaItems WHERE CD = @見積CHARGECD17
             END
           END

           IF    (@見積CHARGECD18 IS NOT NULL AND @見積CHARGECD18 <>'' ) AND  (@見積CHARGE通貨単位CD18 IS NOT NULL AND @見積CHARGE通貨単位CD18 <> '') 
           BEGIN
             EXEC SP_AIT_GET_BAIKA_SURCHARGE @UPD売価管理NO,@見積CHARGECD18,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
                SET @見積CHARGE単価18        = @out_CHARGE単価
				--売価更新処理を追加 2025/11/27 Totec
				SELECT @売価CHARGE単価18     = CAST(単価 AS DECIMAL(12,0)) FROM @TankaItems WHERE CD = @見積CHARGECD18
             END
           END

           IF    (@見積CHARGECD19 IS NOT NULL AND @見積CHARGECD19 <>'' ) AND  (@見積CHARGE通貨単位CD19 IS NOT NULL AND @見積CHARGE通貨単位CD19 <> '') 
           BEGIN
             EXEC SP_AIT_GET_BAIKA_SURCHARGE @UPD売価管理NO,@見積CHARGECD19,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
                SET @見積CHARGE単価19        = @out_CHARGE単価
				--売価更新処理を追加 2025/11/27 Totec
				SELECT @売価CHARGE単価19     = CAST(単価 AS DECIMAL(12,0)) FROM @TankaItems WHERE CD = @見積CHARGECD19
             END
           END

           IF    (@見積CHARGECD20 IS NOT NULL AND @見積CHARGECD20 <>'' ) AND  (@見積CHARGE通貨単位CD20 IS NOT NULL AND @見積CHARGE通貨単位CD20 <> '') 
           BEGIN
             EXEC SP_AIT_GET_BAIKA_SURCHARGE @UPD売価管理NO,@見積CHARGECD20,@OUT_CHARGECD OUTPUT,@out_CHARGE通貨単位CD OUTPUT,@out_CHARGE単位CD OUTPUT,@out_CHARGE単価 OUTPUT,@out_return OUTPUT,@out_message OUTPUT
             IF @OUT_CHARGECD IS NOT NULL AND @out_CHARGE単価 IS NOT NULL  
             BEGIN
                SET @見積CHARGE単価20        = @out_CHARGE単価
				--売価更新処理を追加 2025/11/27 Totec
				SELECT @売価CHARGE単価20     = CAST(単価 AS DECIMAL(12,0)) FROM @TankaItems WHERE CD = @見積CHARGECD20
             END
           END

		 --売価更新処理を追加 2025/11/27 Totec-S
		 DELETE FROM @TankaItems
		 --売価更新処理を追加 2025/11/27 Totec-E

         --②-4 売価情報更新処理

         UPDATE WK_見積明細情報
            SET 管理NO                       = @UPD売価管理NO
               ,担当者CD                     = @見積担当者CD
               ,処理区分                     = @見積処理区分
               ,成約NO                       = @見積成約NO
               ,成約NO枝番                   = @見積成約NO枝番
               ,成約NO行番                   = @見積成約NO行番
               ,貨物区分                     = @見積貨物区分
               ,契約顧客区分                 = @見積契約顧客区分
               ,請求先CD                     = @見積請求先CD
               ,成約先状況1                  = @見積成約先状況1
               ,成約先状況2                  = @見積成約先状況2
               ,成約先状況3                  = @見積成約先状況3
               ,成約先状況4                  = @見積成約先状況4
               ,成約先状況5                  = @見積成約先状況5
               ,成約先状況6                  = @見積成約先状況6
               ,作業形態CD                   = @見積作業形態CD
               ,荷主CD                       = @見積荷主CD
               ,契約期間開始日               = @見積契約期間開始日
               ,契約期間終了日               = @見積契約期間終了日
               ,発地CD                       = @見積発地CD
               ,船社CD                       = @見積船社CD
               ,ルートCD                     = @見積ルートCD
               ,着地CD                       = @見積着地CD
               ,請求項目CD                   = @見積請求項目CD
               ,請求項目通貨CD               = @見積請求項目通貨CD
               ,請求項目単位CD               = @見積請求項目単位CD
               ,請求項目単価                 = @見積請求項目単価
               ,備考                         = @見積備考
               ,運送形態CD                   = @見積運送形態CD
               ,発地2CD                      = @見積発地2CD
               ,発地2住所                    = @見積発地2住所
               ,着地2CD                      = @見積着地2CD
               ,着地2住所                    = @見積着地2住所
               ,CHARGECD1                    = @見積CHARGECD1
               ,CHARGE通貨単位CD1            = @見積CHARGE通貨単位CD1
               ,CHARGE単位CD1                = @見積CHARGE単位CD1
               ,CHARGE単価1                  = @見積CHARGE単価1
               ,CHARGECD2                    = @見積CHARGECD2
               ,CHARGE通貨単位CD2            = @見積CHARGE通貨単位CD2
               ,CHARGE単位CD2                = @見積CHARGE単位CD2
               ,CHARGE単価2                  = @見積CHARGE単価2
               ,CHARGECD3                    = @見積CHARGECD3
               ,CHARGE通貨単位CD3            = @見積CHARGE通貨単位CD3
               ,CHARGE単位CD3                = @見積CHARGE単位CD3
               ,CHARGE単価3                  = @見積CHARGE単価3
               ,CHARGECD4                    = @見積CHARGECD4
               ,CHARGE通貨単位CD4            = @見積CHARGE通貨単位CD4
               ,CHARGE単位CD4                = @見積CHARGE単位CD4
               ,CHARGE単価4                  = @見積CHARGE単価4
               ,CHARGECD5                    = @見積CHARGECD5
               ,CHARGE通貨単位CD5            = @見積CHARGE通貨単位CD5
               ,CHARGE単位CD5                = @見積CHARGE単位CD5
               ,CHARGE単価5                  = @見積CHARGE単価5
               ,CHARGECD6                    = @見積CHARGECD6
               ,CHARGE通貨単位CD6            = @見積CHARGE通貨単位CD6
               ,CHARGE単位CD6                = @見積CHARGE単位CD6
               ,CHARGE単価6                  = @見積CHARGE単価6
               ,CHARGECD7                    = @見積CHARGECD7
               ,CHARGE通貨単位CD7            = @見積CHARGE通貨単位CD7
               ,CHARGE単位CD7                = @見積CHARGE単位CD7
               ,CHARGE単価7                  = @見積CHARGE単価7
               ,CHARGECD8                    = @見積CHARGECD8
               ,CHARGE通貨単位CD8            = @見積CHARGE通貨単位CD8
               ,CHARGE単位CD8                = @見積CHARGE単位CD8
               ,CHARGE単価8                  = @見積CHARGE単価8
               ,CHARGECD9                    = @見積CHARGECD9
               ,CHARGE通貨単位CD9            = @見積CHARGE通貨単位CD9
               ,CHARGE単位CD9                = @見積CHARGE単位CD9
               ,CHARGE単価9                  = @見積CHARGE単価9
               ,CHARGECD10                   = @見積CHARGECD10
               ,CHARGE通貨単位CD10           = @見積CHARGE通貨単位CD10
               ,CHARGE単位CD10               = @見積CHARGE単位CD10
               ,CHARGE単価10                 = @見積CHARGE単価10
               ,CHARGECD11                   = @見積CHARGECD11
               ,CHARGE通貨単位CD11           = @見積CHARGE通貨単位CD11
               ,CHARGE単位CD11               = @見積CHARGE単位CD11
               ,CHARGE単価11                 = @見積CHARGE単価11
               ,CHARGECD12                   = @見積CHARGECD12
               ,CHARGE通貨単位CD12           = @見積CHARGE通貨単位CD12
               ,CHARGE単位CD12               = @見積CHARGE単位CD12
               ,CHARGE単価12                 = @見積CHARGE単価12
               ,CHARGECD13                   = @見積CHARGECD13
               ,CHARGE通貨単位CD13           = @見積CHARGE通貨単位CD13
               ,CHARGE単位CD13               = @見積CHARGE単位CD13
               ,CHARGE単価13                 = @見積CHARGE単価13
               ,CHARGECD14                   = @見積CHARGECD14
               ,CHARGE通貨単位CD14           = @見積CHARGE通貨単位CD14
               ,CHARGE単位CD14               = @見積CHARGE単位CD14
               ,CHARGE単価14                 = @見積CHARGE単価14
               ,CHARGECD15                   = @見積CHARGECD15
               ,CHARGE通貨単位CD15           = @見積CHARGE通貨単位CD15
               ,CHARGE単位CD15               = @見積CHARGE単位CD15
               ,CHARGE単価15                 = @見積CHARGE単価15
               ,CHARGECD16                   = @見積CHARGECD16
               ,CHARGE通貨単位CD16           = @見積CHARGE通貨単位CD16
               ,CHARGE単位CD16               = @見積CHARGE単位CD16
               ,CHARGE単価16                 = @見積CHARGE単価16
               ,CHARGECD17                   = @見積CHARGECD17
               ,CHARGE通貨単位CD17           = @見積CHARGE通貨単位CD17
               ,CHARGE単位CD17               = @見積CHARGE単位CD17
               ,CHARGE単価17                 = @見積CHARGE単価17
               ,CHARGECD18                   = @見積CHARGECD18
               ,CHARGE通貨単位CD18           = @見積CHARGE通貨単位CD18
               ,CHARGE単位CD18               = @見積CHARGE単位CD18
               ,CHARGE単価18                 = @見積CHARGE単価18
               ,CHARGECD19                   = @見積CHARGECD19
               ,CHARGE通貨単位CD19           = @見積CHARGE通貨単位CD19
               ,CHARGE単位CD19               = @見積CHARGE単位CD19
               ,CHARGE単価19                 = @見積CHARGE単価19
               ,CHARGECD20                   = @見積CHARGECD20
               ,CHARGE通貨単位CD20           = @見積CHARGE通貨単位CD20
               ,CHARGE単位CD20               = @見積CHARGE単位CD20
               ,CHARGE単価20                 = @見積CHARGE単価20
               ,TTS通貨CD                    = @見積TTS通貨CD
               ,TTS単価                      = @見積TTS単価
               ,BASEFREIGHT通貨CD            = @見積BASEFREIGHT通貨CD
               ,BASEFREIGHT単価              = @見積BASEFREIGHT単価
               ,GRI通貨CD                    = @見積GRI通貨CD
               ,GRI単価                      = @見積GRI単価
               ,FREETIME                     = @見積FREETIME
               ,FREETIME備考                 = @見積FREETIME備考
               ,合計概算                     = @見積合計概算
               ,粗利                         = @見積粗利
               ,粗利率                       = @見積粗利率
               ,サーチャージ改定日           = @見積サーチャージ改定日
               ,D_O_CHARGECD                 = @見積D_O_CHARGECD
               ,D_O_CHARGE通貨単位CD         = @見積D_O_CHARGE通貨単位CD
               ,D_O_CHARGE単位CD             = @見積D_O_CHARGE単位CD
               ,D_O_CHARGE単価               = @見積D_O_CHARGE単価
--               ,連携状態FLG                  = @見積連携状態FLG
               ,連携状態FLG                  = '0'   -- 2024/09/27 複写時は連携状態FLGは0に

               ,並び順_契約期間開始日        = @見積並び順_契約期間開始日
               ,並び順_契約期間終了日        = @見積並び順_契約期間終了日
               ,並び順_発地CD                = @見積並び順_発地CD
               ,並び順_船社CD                = @見積並び順_船社CD
               ,並び順_ルートCD              = @見積並び順_ルートCD
               ,並び順_着地CD                = @見積並び順_着地CD
               ,並び順_FREETIME              = @見積並び順_FREETIME
               ,並び順_請求項目単位CD        = @見積並び順_請求項目単位CD
               ,FAKフラグ                    = @見積FAKフラグ
    --            UpdUserID
               ,UpdPgmID                     = 'SP_AIT_WK_MITUMORI_MEISAI_UPDATE_FUKUSHA'
               ,UpdDatetime                  =getdate()
			   --売価更新処理を追加 2025/11/27 Totec-S
               ,売価_CHARGE単価01            = @売価CHARGE単価1
               ,売価_CHARGE単価02            = @売価CHARGE単価2
               ,売価_CHARGE単価03            = @売価CHARGE単価3
               ,売価_CHARGE単価04            = @売価CHARGE単価4
               ,売価_CHARGE単価05            = @売価CHARGE単価5
               ,売価_CHARGE単価06            = @売価CHARGE単価6
               ,売価_CHARGE単価07            = @売価CHARGE単価7
               ,売価_CHARGE単価08            = @売価CHARGE単価8
               ,売価_CHARGE単価09            = @売価CHARGE単価9
               ,売価_CHARGE単価10            = @売価CHARGE単価10
               ,売価_CHARGE単価11            = @売価CHARGE単価11
               ,売価_CHARGE単価12            = @売価CHARGE単価12
               ,売価_CHARGE単価13            = @売価CHARGE単価13
               ,売価_CHARGE単価14            = @売価CHARGE単価14
               ,売価_CHARGE単価15            = @売価CHARGE単価15
               ,売価_CHARGE単価16            = @売価CHARGE単価16
               ,売価_CHARGE単価17            = @売価CHARGE単価17
               ,売価_CHARGE単価18            = @売価CHARGE単価18
               ,売価_CHARGE単価19            = @売価CHARGE単価19
               ,売価_CHARGE単価20            = @売価CHARGE単価20
               ,売価_GRI単価                 = @売価GRI単価
               ,売価_BASEFREIGHT単価         = @売価BASEFREIGHT単価
			   --売価更新処理を追加 2025/11/27 Totec-E
          WHERE WK_管理NO= @WK_管理NO
            AND 仕入売価 = '売価タリフ'
            AND 使用ユーザ = @in_CreateUserID
            AND 管理NO = @見積管理NO;
         END -- Ifの終了

       ELSE
         BEGIN
           UPDATE WK_見積明細情報
              SET 連携状態FLG = '0'
                 ,UpdPgmID       = 'SP_AIT_WK_MITUMORI_MEISAI_UPDATE_FUKUSHA'
                 ,UpdDatetime     = getdate()
            WHERE WK_管理NO= @WK_管理NO
             AND 仕入売価 = '売価タリフ'
              AND 使用ユーザ = @in_CreateUserID
              AND 管理NO = @見積管理NO;
         END



        FETCH NEXT FROM curBaika
         INTO 
             @見積WK_管理NO
            ,@見積使用ユーザ
            ,@見積仕入売価
            ,@見積管理NO
            ,@見積担当者CD
            ,@見積処理区分
            ,@見積成約NO
            ,@見積成約NO枝番
            ,@見積成約NO行番
            ,@見積貨物区分
            ,@見積契約顧客区分
            ,@見積請求先CD
            ,@見積成約先状況1
            ,@見積成約先状況2
            ,@見積成約先状況3
            ,@見積成約先状況4
            ,@見積成約先状況5
            ,@見積成約先状況6
            ,@見積作業形態CD
            ,@見積荷主CD
            ,@見積契約期間開始日
            ,@見積契約期間終了日
            ,@見積発地CD
            ,@見積船社CD
            ,@見積ルートCD
            ,@見積着地CD
            ,@見積請求項目CD
            ,@見積請求項目通貨CD
            ,@見積請求項目単位CD
            ,@見積請求項目単価
            ,@見積備考
            ,@見積運送形態CD
            ,@見積発地2CD
            ,@見積発地2住所
            ,@見積着地2CD
            ,@見積着地2住所
            ,@見積CHARGECD1
            ,@見積CHARGE通貨単位CD1
            ,@見積CHARGE単位CD1
            ,@見積CHARGE単価1
            ,@見積CHARGECD2
            ,@見積CHARGE通貨単位CD2
            ,@見積CHARGE単位CD2
            ,@見積CHARGE単価2
            ,@見積CHARGECD3
            ,@見積CHARGE通貨単位CD3
            ,@見積CHARGE単位CD3
            ,@見積CHARGE単価3
            ,@見積CHARGECD4
            ,@見積CHARGE通貨単位CD4
            ,@見積CHARGE単位CD4
            ,@見積CHARGE単価4
            ,@見積CHARGECD5
            ,@見積CHARGE通貨単位CD5
            ,@見積CHARGE単位CD5
            ,@見積CHARGE単価5
            ,@見積CHARGECD6
            ,@見積CHARGE通貨単位CD6
            ,@見積CHARGE単位CD6
            ,@見積CHARGE単価6
            ,@見積CHARGECD7
            ,@見積CHARGE通貨単位CD7
            ,@見積CHARGE単位CD7
            ,@見積CHARGE単価7
            ,@見積CHARGECD8
            ,@見積CHARGE通貨単位CD8
            ,@見積CHARGE単位CD8
            ,@見積CHARGE単価8
            ,@見積CHARGECD9
            ,@見積CHARGE通貨単位CD9
            ,@見積CHARGE単位CD9
            ,@見積CHARGE単価9
            ,@見積CHARGECD10
            ,@見積CHARGE通貨単位CD10
            ,@見積CHARGE単位CD10
            ,@見積CHARGE単価10
            ,@見積CHARGECD11
            ,@見積CHARGE通貨単位CD11
            ,@見積CHARGE単位CD11
            ,@見積CHARGE単価11
            ,@見積CHARGECD12
            ,@見積CHARGE通貨単位CD12
            ,@見積CHARGE単位CD12
            ,@見積CHARGE単価12
            ,@見積CHARGECD13
            ,@見積CHARGE通貨単位CD13
            ,@見積CHARGE単位CD13
            ,@見積CHARGE単価13
            ,@見積CHARGECD14
            ,@見積CHARGE通貨単位CD14
            ,@見積CHARGE単位CD14
            ,@見積CHARGE単価14
            ,@見積CHARGECD15
            ,@見積CHARGE通貨単位CD15
            ,@見積CHARGE単位CD15
            ,@見積CHARGE単価15
            ,@見積CHARGECD16
            ,@見積CHARGE通貨単位CD16
            ,@見積CHARGE単位CD16
            ,@見積CHARGE単価16
            ,@見積CHARGECD17
            ,@見積CHARGE通貨単位CD17
            ,@見積CHARGE単位CD17
            ,@見積CHARGE単価17
            ,@見積CHARGECD18
            ,@見積CHARGE通貨単位CD18
            ,@見積CHARGE単位CD18
            ,@見積CHARGE単価18
            ,@見積CHARGECD19
            ,@見積CHARGE通貨単位CD19
            ,@見積CHARGE単位CD19
            ,@見積CHARGE単価19
            ,@見積CHARGECD20
            ,@見積CHARGE通貨単位CD20
            ,@見積CHARGE単位CD20
            ,@見積CHARGE単価20
            ,@見積TTS通貨CD
            ,@見積TTS単価
            ,@見積BASEFREIGHT通貨CD
            ,@見積BASEFREIGHT単価
            ,@見積GRI通貨CD
            ,@見積GRI単価
            ,@見積FREETIME
            ,@見積FREETIME備考
            ,@見積合計概算
            ,@見積粗利
            ,@見積粗利率
            ,@見積サーチャージ改定日
            ,@見積D_O_CHARGECD
            ,@見積D_O_CHARGE通貨単位CD
            ,@見積D_O_CHARGE単位CD
            ,@見積D_O_CHARGE単価
            ,@見積連携状態FLG
            ,@見積並び順_契約期間開始日
            ,@見積並び順_契約期間終了日
            ,@見積並び順_発地CD
            ,@見積並び順_船社CD
            ,@見積並び順_ルートCD
            ,@見積並び順_着地CD
            ,@見積並び順_FREETIME
            ,@見積並び順_請求項目単位CD
            ,@見積FAKフラグ
		    ,@見積Freight区分  -- Freight区分を更新条件に追加 2025.07.31
			--売価更新処理を追加 2025/11/27 Totec-S
			,@売価CHARGE単価1
			,@売価CHARGE単価2
			,@売価CHARGE単価3
			,@売価CHARGE単価4
			,@売価CHARGE単価5
			,@売価CHARGE単価6
			,@売価CHARGE単価7
			,@売価CHARGE単価8
			,@売価CHARGE単価9
			,@売価CHARGE単価10
			,@売価CHARGE単価11
			,@売価CHARGE単価12
			,@売価CHARGE単価13
			,@売価CHARGE単価14
			,@売価CHARGE単価15
			,@売価CHARGE単価16
			,@売価CHARGE単価17
			,@売価CHARGE単価18
			,@売価CHARGE単価19
			,@売価CHARGE単価20
			,@売価BASEFREIGHT単価
			,@売価GRI単価
			--売価更新処理を追加 2025/11/27 Totec-E
       END
       CLOSE curBaika;
       DEALLOCATE curBaika;

  SET  @out_return =1  -- 正常終了
  SET  @out_message=''

  END TRY  
  BEGIN CATCH 
    SET @out_return = 0;  -- 異常終了
    SET @out_message = ERROR_MESSAGE();

  END CATCH;
END;
GO

