USE [testfg]
GO

/****** Object:  StoredProcedure [dbo].[SEIKYUU_SYUTURYOKU_IKKATU_LCL]    Script Date: 2024/01/25 9:34:36 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO



ALTER PROCEDURE [dbo].[SEIKYUU_SYUTURYOKU_IKKATU_LCL]
  @in_syori_datetime datetime
, @in_query_kensaku_min INT
, @in_query_kensaku_max INT
, @in_tanto NVARCHAR(30)
, @out_return BIT OUTPUT
, @out_message NVARCHAR(MAX) OUTPUT
AS
BEGIN
  BEGIN TRY
    
    -- 一時テーブル(#TEMP_SEIKYUU_SYUTURYOKU_IKKATU)定義
    IF OBJECT_ID(N'tempdb.. #TEMP_SEIKYUU_SYUTURYOKU_IKKATU', N'U') IS NOT NULL
      DROP TABLE  #TEMP_SEIKYUU_SYUTURYOKU_IKKATU;
    CREATE TABLE  #TEMP_SEIKYUU_SYUTURYOKU_IKKATU
    ( 
      [成約NO] NVARCHAR(12)
	)
    
    -- 成約Noの保持
    INSERT INTO #TEMP_SEIKYUU_SYUTURYOKU_IKKATU
    SELECT
      MM.成約NO 
    FROM 
      ( 
	     SELECT 
             成約NO
           , SUM(COUNT(*)) OVER (ORDER BY 成約NO) AS TOTALCOUNT
         FROM 
           T_見積明細情報LCL
         WHERE
               処理区分 = '2'
           AND 担当者CD = @in_tanto
           AND FGC_LASTMODIFIER = @in_tanto
           AND FGC_LASTMODIFYDATE >= @in_syori_datetime 
         GROUP BY
           成約NO
	   ) MM
    WHERE 
          TOTALCOUNT > @in_query_kensaku_min
      AND TOTALCOUNT <= @in_query_kensaku_max
    ORDER BY MM.成約NO;

    --**明細登録
    INSERT INTO WK_SB取込用成約請求
    SELECT
         見積NO ,管理NO , @in_tanto , 処理区分 , 成約NO , 成約NO枝番 , 成約NO行
       , 貨物区分 , 契約顧客区分 , 請求先CD
       , 成約先状況1 , 成約先状況2 , 成約先状況3 , 成約先状況4 , 成約先状況5 , 成約先状況6
       , 作業形態CD , 荷主CD , 契約期間開始日 , 契約期間終了日
       , 発地CD , 船社CD , ルートCD , 着地CD
       , 請求項目CD , 請求項目通貨CD , 請求項目単位CD , 請求項目単価 , 備考
       , 運送形態CD , 発地2CD , 発地2住所 , 着地2CD , 着地2住所
       , IIF(Charge単価1  IS NULL, NULL, ChargeCD1 ) , Charge通貨単位CD1 , Charge単位CD1 , Charge単価1
       , IIF(Charge単価2  IS NULL, NULL, ChargeCD2 ) , Charge通貨単位CD2 , Charge単位CD2 , Charge単価2
       , IIF(Charge単価3  IS NULL, NULL, ChargeCD3 ) , Charge通貨単位CD3 , Charge単位CD3 , Charge単価3
       , IIF(Charge単価4  IS NULL, NULL, ChargeCD4 ) , Charge通貨単位CD4 , Charge単位CD4 , Charge単価4
       , IIF(Charge単価5  IS NULL, NULL, ChargeCD5 ) , Charge通貨単位CD5 , Charge単位CD5 , Charge単価5
       , IIF(Charge単価6  IS NULL, NULL, ChargeCD6 ) , Charge通貨単位CD6 , Charge単位CD6 , Charge単価6
       , IIF(Charge単価7  IS NULL, NULL, ChargeCD7 ) , Charge通貨単位CD7 , Charge単位CD7 , Charge単価7
       , IIF(Charge単価8  IS NULL, NULL, ChargeCD8 ) , Charge通貨単位CD8 , Charge単位CD8 , Charge単価8
       , IIF(Charge単価9  IS NULL, NULL, ChargeCD9 ) , Charge通貨単位CD9 , Charge単位CD9 , Charge単価9
       , IIF(Charge単価10 IS NULL, NULL, ChargeCD10) , Charge通貨単位CD10 , Charge単位CD10 , Charge単価10
       , IIF(Charge単価11 IS NULL, NULL, ChargeCD11) , Charge通貨単位CD11 , Charge単位CD11 , Charge単価11
       , IIF(Charge単価12 IS NULL, NULL, ChargeCD12) , Charge通貨単位CD12 , Charge単位CD12 , Charge単価12
       , IIF(Charge単価13 IS NULL, NULL, ChargeCD13) , Charge通貨単位CD13 , Charge単位CD13 , Charge単価13
       , IIF(Charge単価14 IS NULL, NULL, ChargeCD14) , Charge通貨単位CD14 , Charge単位CD14 , Charge単価14
       , IIF(Charge単価15 IS NULL, NULL, ChargeCD15) , Charge通貨単位CD15 , Charge単位CD15 , Charge単価15
       , IIF(Charge単価16 IS NULL, NULL, ChargeCD16) , Charge通貨単位CD16 , Charge単位CD16 , Charge単価16
       , IIF(Charge単価17 IS NULL, NULL, ChargeCD17) , Charge通貨単位CD17 , Charge単位CD17 , Charge単価17
       , IIF(Charge単価18 IS NULL, NULL, ChargeCD18) , Charge通貨単位CD18 , Charge単位CD18 , Charge単価18
       , IIF(Charge単価19 IS NULL, NULL, ChargeCD19) , Charge通貨単位CD19 , Charge単位CD19 , Charge単価19
       , IIF(Charge単価20 IS NULL, NULL, ChargeCD20) , Charge通貨単位CD20 , Charge単位CD20 , Charge単価20
    FROM
      T_見積明細情報LCL MM
    WHERE
       EXISTS (SELECT 1 FROM #TEMP_SEIKYUU_SYUTURYOKU_IKKATU A WHERE A.成約NO = MM.成約NO)
   
    --**DOチャージの登録
    INSERT INTO WK_SB取込用成約請求
   	SELECT
         見積NO ,'DO'+SUBSTRING(管理NO,3,LEN(管理NO) - 2) , @in_tanto , 処理区分 , MM.成約NO ,MM.成約NO枝番 , CONVERT(int, MM.成約NO行)-1
       , 貨物区分 , 契約顧客区分 , 請求先CD
       , 成約先状況1 , 成約先状況2 , 成約先状況3 , 成約先状況4 , 成約先状況5 , 成約先状況6
       , 作業形態CD , 荷主CD , 契約期間開始日 , 契約期間終了日
       , 発地CD , 船社CD , ルートCD , 着地CD
       , D_O_CHARGECD , D_O_CHARGE通貨単位CD , D_O_CHARGE単位CD , D_O_CHARGE単価, 備考
       , 運送形態CD , 発地2CD , 発地2住所 , 着地2CD , 着地2住所
       , NULL , NULL , NULL , NULL --Charge1
       , NULL , NULL , NULL , NULL --Charge2
       , NULL , NULL , NULL , NULL --Charge3
       , NULL , NULL , NULL , NULL --Charge4
       , NULL , NULL , NULL , NULL --Charge5
       , NULL , NULL , NULL , NULL --Charge6
       , NULL , NULL , NULL , NULL --Charge7
       , NULL , NULL , NULL , NULL --Charge8
       , NULL , NULL , NULL , NULL --Charge9
       , NULL , NULL , NULL , NULL  --Charge10
       , NULL , NULL , NULL , NULL  --Charge11
       , NULL , NULL , NULL , NULL  --Charge12
       , NULL , NULL , NULL , NULL  --Charge13
       , NULL , NULL , NULL , NULL  --Charge14
       , NULL , NULL , NULL , NULL  --Charge15
       , NULL , NULL , NULL , NULL  --Charge16
       , NULL , NULL , NULL , NULL  --Charge17
       , NULL , NULL , NULL , NULL  --Charge18
       , NULL , NULL , NULL , NULL  --Charge19
       , NULL , NULL , NULL , NULL  --Charge20
    FROM
      T_見積明細情報LCL MM 
	  INNER JOIN  (
                     SELECT
                         成約NO
                       , 成約NO枝番
                       , 成約NO行
                       ,row_number() over (partition by 成約NO order by 成約NO, 成約NO枝番 ,成約NO行 ) as rank
                      FROM
                        T_見積明細情報 MM
                      WHERE
                        EXISTS (SELECT 1 FROM #TEMP_SEIKYUU_SYUTURYOKU_IKKATU A WHERE A.成約NO = MM.成約NO)
                      GROUP BY
                         成約NO
                       , 成約NO枝番
                       , 成約NO行 
                   ) TARGET_SEIYAKU
      ON  MM.成約NO = TARGET_SEIYAKU.成約NO 
      AND MM.成約NO枝番 = TARGET_SEIYAKU.成約NO枝番 
      AND MM.成約NO行 = TARGET_SEIYAKU.成約NO行 
    WHERE
           rank = 1
      AND  MM.D_O_CHARGE単価 IS NOT NULL;

    SET @out_return = 1;  -- 正常終了
  END TRY  
  BEGIN CATCH 
    SET @out_return = 0;  -- 異常終了
	SET @out_message = ERROR_MESSAGE();
  END CATCH;
END;
GO


