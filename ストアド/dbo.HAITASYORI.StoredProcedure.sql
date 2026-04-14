USE [TestFG]
GO

/****** Object:  StoredProcedure [dbo].[HAITASYORI]    Script Date: 2024/11/18 18:23:18 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

/**************************************************************
'*機能：バッチ処理実行時に排他処理の為、M_HAITAテーブルにフラグを立てる処理
'*処理概要： SYORIKBN 01:原価新規
'*                    02:原価更新
'*                    03:原価削除
'*                    11:請求新規
'*                    12:請求更新
'*                    13:請求削除
'*作成者：H.N
'*作成日：2024/11/18
'**************************************************************/
CREATE PROCEDURE [dbo].[HAITASYORI]
  @in_SYORIKBN        nvarchar(2)  
, @in_SYORIMODE       nvarchar(1)   -- 0:未処理  1:処理中
, @out_return         BIT OUTPUT
, @out_message        NVARCHAR(MAX) OUTPUT
AS
BEGIN
  DECLARE @SYORIMODE  nvarchar(1) -- 0:未処理  1:処理中
  DECLARE @sqlcmd NVARCHAR(4000);

  IF @in_SYORIMODE =1  --ロック時のみエラーチェックを行ってから処理
    BEGIN
      SELECT @SYORIMODE = SYORIMODE
    	FROM M_HAITA
       WHERE SYORIKBN = @in_SYORIKBN 
      IF @SYORIMODE = 1
        BEGIN
	      SET @out_return = 0
	      SET @out_message='バッチ実行中です。暫くお待ちください。'
          RETURN;
	    END
    END
	SET @sqlcmd = 'sqlcmd -S SV056DB -d TestFG -v SYORIKBNValue=' + @in_SYORIKBN + ' -v SYORIMODEValue=' + @in_SYORIMODE + ' -Q "UPDATE M_HAITA SET SYORIMODE = $(SYORIMODEValue) WHERE SYORIKBN= $(SYORIKBNValue)  "';
    EXEC xp_cmdshell @sqlcmd;
    SET @out_return = 1 --正常終了
END;
GO


