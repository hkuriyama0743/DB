USE [TestFG]
GO

/****** Object:  StoredProcedure [dbo].[SP_NOMO_JINJI]    Script Date: 2024/10/18 16:51:01 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

ALTER PROCEDURE [dbo].[MITSUMORIKANRI_ERROR_CHECK]
  @deteildata_jsonstring NVARCHAR(MAX)
, @out_return BIT OUTPUT
, @out_message NVARCHAR(MAX) OUTPUT

AS
BEGIN
  BEGIN TRY

/*
declare @errmsg nvarchar(max)
EXECUTE [loopback].[TESTSYSTEM].[dbo].[P_INS_T_SYSTEM_LOG] 1 , 'Start'  ,'' ,''
set @errmsg = ' @deteildata_jsonstring:' +  @deteildata_jsonstring
EXECUTE [loopback].[TESTSYSTEM].[dbo].[P_INS_T_SYSTEM_LOG] 1 , @errmsg  ,'' ,''
*/
    SET @out_return = 0;  -- 異常終了

    --Key情報
    DECLARE @変更前適用開始日 date
    DECLARE @変更前適用終了日 date
    DECLARE @変更後適用開始日 date
    DECLARE @変更後適用終了日 date
    DECLARE @変更前発地CD     NVARCHAR(5)
    DECLARE @変更前着地CD     NVARCHAR(5)
    DECLARE @変更前船社CD     NVARCHAR(5)   
    DECLARE @変更前ルートCD   NVARCHAR(5)

    DECLARE @BFKEY              NVARCHAR(100)
    DECLARE @BF変更後適用開始日 NVARCHAR(100)
    DECLARE @BF変更後適用終了日 NVARCHAR(100)

    -- 一時テーブル_明細( #TEMP_DETAIL_JSON)定義
    IF OBJECT_ID(N'tempdb.. #TEMP_DETAIL_JSON', N'U') IS NOT NULL
      DROP TABLE  #TEMP_DETAIL_JSON;
    CREATE TABLE  #TEMP_DETAIL_JSON

    ( 
        [変更前適用開始日] date
      , [変更前適用終了日] date
      , [変更後適用開始日] date
      , [変更後適用終了日] date
      , [発地CD]           NVARCHAR(5)
      , [着地CD]           NVARCHAR(5)
      , [船社CD]           NVARCHAR(3)
      , [ルートCD]         NVARCHAR(5)
      , [請求項目単位CD]   NVARCHAR(5)
      , [登録対象]         NVARCHAR(1)
    );

    -- 一時テーブルにJSONデータ展開
    INSERT INTO  #TEMP_DETAIL_JSON
    SELECT
        IIF([変更前適用開始日] IS NULL, NULL ,CONVERT(DATE, CONVERT(DATETIME, [変更前適用開始日] - 2)))
      , IIF([変更前適用終了日] IS NULL, NULL ,CONVERT(DATE, CONVERT(DATETIME, [変更前適用終了日] - 2)))
      , IIF([変更後適用開始日] IS NULL, NULL ,CONVERT(DATE, CONVERT(DATETIME, [変更後適用開始日] - 2)))
      , IIF([変更後適用終了日] IS NULL, NULL ,CONVERT(DATE, CONVERT(DATETIME, [変更後適用終了日] - 2)))
      , [変更前発地CD]
      , [変更前着地CD]
      , [変更前船社CD]
      , [変更前ルートCD]
      , [請求項目単位CD]
      , [登録対象]
    FROM
      OPENJSON(@deteildata_jsonstring) 
    WITH
    (
        [変更前適用開始日] int                   '$."変更前適用開始日"'
      , [変更前適用終了日] int                   '$."変更前適用終了日"'
      , [変更後適用開始日] int                   '$."変更後適用開始日"'
      , [変更後適用終了日] int                   '$."変更後適用終了日"'
      , [変更前発地CD] NVARCHAR(5)                     '$."変更前発地CD"'
      , [変更前着地CD] NVARCHAR(5)                     '$."変更前着地CD"'
      , [変更前船社CD] NVARCHAR(3)                     '$."変更前船社CD"'
      , [変更前ルートCD] NVARCHAR(5)                   '$."変更前ルートCD"'      
      , [請求項目単位CD] NVARCHAR(5)                   '$."請求項目単位CD"'      
      , [登録対象] NVARCHAR(1)                   '$."登録対象"'
    )
    WHERE
        [登録対象] = '1';


    DECLARE cur CURSOR
      LOCAL FAST_FORWARD 
    FOR
    SELECT 
           変更前適用開始日
          ,変更前適用終了日
          ,変更後適用開始日
          ,変更後適用終了日
          ,発地CD
          ,着地CD
          ,船社CD
          ,ルートCD
      FROM #TEMP_DETAIL_JSON
  ORDER BY 発地CD
          ,着地CD
          ,船社CD
          ,変更前適用開始日
          ,変更前適用終了日
          ,ルートCD
          ,請求項目単位CD

    OPEN cur;
    -- 先頭レコード読み込み
    FETCH NEXT FROM cur
     INTO  @変更前適用開始日
          ,@変更前適用終了日
          ,@変更後適用開始日
          ,@変更後適用終了日
          ,@変更前発地CD
          ,@変更前着地CD
          ,@変更前船社CD
          ,@変更前ルートCD

    WHILE @@FETCH_STATUS = 0
      BEGIN

        IF @BFKEY = CONVERT(NVARCHAR,@変更前適用開始日) + CONVERT(NVARCHAR,@変更前適用終了日) + @変更前発地CD + @変更前着地CD + @変更前船社CD + @変更前ルートCD
          BEGIN

            IF @BF変更後適用開始日 <> @変更後適用開始日 OR @BF変更後適用終了日 <> @変更後適用終了日 --Key(成約NO)が同じで開始日又は終了日が異なる時
              BEGIN
                SET @out_return = 0;  -- 異常終了
                SET @out_message = '成約NO単位で適用開始日、適用終了日は同一日を設定してください。' + CHAR(13) + CHAR(10) + '適用開始日：' + CONVERT(NVARCHAR,@変更後適用開始日) + ' 適用終了日：' + CONVERT(NVARCHAR,@変更後適用終了日) + CHAR(13) + CHAR(10) + '発地:' + @変更前発地CD + ' 着地:' + @変更前着地CD + ' 船社:' + @変更前船社CD + ' サービス:'+ @変更前ルートCD;
                RETURN;
              END
          END
        ELSE
          BEGIN
            SET @BFKEY = CONVERT(NVARCHAR,@変更前適用開始日) + CONVERT(NVARCHAR,@変更前適用終了日) + @変更前発地CD + @変更前着地CD + @変更前船社CD + @変更前ルートCD
            SET @BF変更後適用開始日 = CONVERT(NVARCHAR,@変更後適用開始日)
            SET @BF変更後適用終了日 = CONVERT(NVARCHAR,@変更後適用終了日)

          END

        FETCH NEXT FROM cur
        INTO  @変更前適用開始日
            ,@変更前適用終了日
            ,@変更後適用開始日
            ,@変更後適用終了日
            ,@変更前発地CD
            ,@変更前着地CD
            ,@変更前船社CD
            ,@変更前ルートCD
      END


    CLOSE cur;
    DEALLOCATE cur;

    SET  @out_return =1  -- 正常終了
    SET  @out_message=''
  END TRY  
  BEGIN CATCH 
    SET @out_return = 0;  -- 異常終了
    SET @out_message = ERROR_MESSAGE();

  END CATCH;
END;
GO


