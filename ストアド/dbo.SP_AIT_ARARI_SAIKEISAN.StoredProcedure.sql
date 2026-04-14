USE [testfg]
GO

/****** Object:  StoredProcedure [dbo].[SP_AIT_ARARI_SAIKEISAN]    Script Date: 2024/09/26 14:27:13 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

/*****************************************************************/
/** 処理概要：T_見積明細情報を成約NO単位に粗利を再計算する処理 ***/
/**    [合計概算][粗利][粗利率]                                ***/
/**                                                            ***/
/** 作成者：H.N                                                ***/
/** 作成日：24/9/25                                            ***/
/*****************************************************************/

CREATE PROCEDURE [dbo].[SP_AIT_ARARI_SAIKEISAN]
   @in_成約NO      nvarchar(12)
 , @out_return BIT OUTPUT
 , @out_message NVARCHAR(MAX) OUTPUT


AS
BEGIN
  BEGIN TRY

declare @errmsg nvarchar(max)

    -- T_見積明細情報格納用変数
    DECLARE @見積NO               NVARCHAR(14)
    DECLARE @管理NO               NVARCHAR(36)
    DECLARE @成約NO               NVARCHAR(12)
    DECLARE @成約NO枝番           NVARCHAR(4)
    DECLARE @成約NO行             NVARCHAR(2)
    DECLARE @請求項目CD           NVARCHAR(4)
    DECLARE @請求項目通貨CD       NVARCHAR(4)
    DECLARE @請求項目単位CD       NVARCHAR(4)
    DECLARE @請求項目単価         DECIMAL(12,0)
    DECLARE @CHARGE通貨単位CD1    NVARCHAR(4)
    DECLARE @CHARGE単価1          DECIMAL(12,0)
    DECLARE @CHARGE通貨単位CD2    NVARCHAR(4)
    DECLARE @CHARGE単価2          DECIMAL(12,0)
    DECLARE @CHARGE通貨単位CD3    NVARCHAR(4)
    DECLARE @CHARGE単価3          DECIMAL(12,0)
    DECLARE @CHARGE通貨単位CD4    NVARCHAR(4)
    DECLARE @CHARGE単価4          DECIMAL(12,0)
    DECLARE @CHARGE通貨単位CD5    NVARCHAR(4)
    DECLARE @CHARGE単価5          DECIMAL(12,0)
    DECLARE @CHARGE通貨単位CD6    NVARCHAR(4)
    DECLARE @CHARGE単価6          DECIMAL(12,0)
    DECLARE @CHARGE通貨単位CD7    NVARCHAR(4)
    DECLARE @CHARGE単価7          DECIMAL(12,0)
    DECLARE @CHARGE通貨単位CD8    NVARCHAR(4)
    DECLARE @CHARGE単価8          DECIMAL(12,0)
    DECLARE @CHARGE通貨単位CD9    NVARCHAR(4)
    DECLARE @CHARGE単価9          DECIMAL(12,0)
    DECLARE @CHARGE通貨単位CD10   NVARCHAR(4)
    DECLARE @CHARGE単価10         DECIMAL(12,0)
    DECLARE @CHARGE通貨単位CD11   NVARCHAR(4)
    DECLARE @CHARGE単価11         DECIMAL(12,0)
    DECLARE @CHARGE通貨単位CD12   NVARCHAR(4)
    DECLARE @CHARGE単価12         DECIMAL(12,0)
    DECLARE @CHARGE通貨単位CD13   NVARCHAR(4)
    DECLARE @CHARGE単価13         DECIMAL(12,0)
    DECLARE @CHARGE通貨単位CD14   NVARCHAR(4)
    DECLARE @CHARGE単価14         DECIMAL(12,0)
    DECLARE @CHARGE通貨単位CD15   NVARCHAR(4)
    DECLARE @CHARGE単価15         DECIMAL(12,0)
    DECLARE @CHARGE通貨単位CD16   NVARCHAR(4)
    DECLARE @CHARGE単価16         DECIMAL(12,0)
    DECLARE @CHARGE通貨単位CD17   NVARCHAR(4)
    DECLARE @CHARGE単価17         DECIMAL(12,0)
    DECLARE @CHARGE通貨単位CD18   NVARCHAR(4)
    DECLARE @CHARGE単価18         DECIMAL(12,0)
    DECLARE @CHARGE通貨単位CD19   NVARCHAR(4)
    DECLARE @CHARGE単価19         DECIMAL(12,0)
    DECLARE @CHARGE通貨単位CD20   NVARCHAR(4)
    DECLARE @CHARGE単価20         DECIMAL(12,0)
    DECLARE @TTS通貨CD            NVARCHAR(4)
    DECLARE @TTS単価              DECIMAL(12,0)
    DECLARE @BASEFREIGHT通貨CD    NVARCHAR(4)
    DECLARE @BASEFREIGHT単価      DECIMAL(12,0)
    DECLARE @GRI通貨CD            NVARCHAR(4)
    DECLARE @GRI単価              DECIMAL(12,0)
    DECLARE @D_O_CHARGE通貨単位CD NVARCHAR(4)
    DECLARE @D_O_CHARGE単価       DECIMAL(12,0)

    --計算時に使用する変数
    DECLARE @JPY_サーチャージ合計 DECIMAL(12,0)
    DECLARE @USD_サーチャージ合計 DECIMAL(12,0)
    DECLARE @売上合計概算         DECIMAL(12,0)
    DECLARE @仕入合計概算         DECIMAL(12,0)


    DECLARE @原価項目通貨CD NVARCHAR(4);
    DECLARE @原価項目単価 DECIMAL(12, 0);
    DECLARE @原価TTS通貨CD NVARCHAR(4);
    DECLARE @原価TTS単価 DECIMAL(12, 0);


    DECLARE @RECCNT      DECIMAL(12,0)


    SET @out_return  =0 ;
    SET @out_message ='';

	-- カーソル宣言 
    DECLARE cur CURSOR
      LOCAL FAST_FORWARD 
    FOR
      SELECT  
             見積NO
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
       FROM T_見積明細情報
      WHERE 成約NO = @in_成約NO
   ORDER BY  成約NO
            ,成約NO枝番
            ,成約NO行

      -- カーソルオープン
    OPEN cur;
    -- 先頭レコード読み込み
    FETCH NEXT FROM cur
     INTO @見積NO              
         ,@管理NO              
         ,@成約NO              
         ,@成約NO枝番          
         ,@成約NO行            
         ,@請求項目CD          
         ,@請求項目通貨CD      
         ,@請求項目単位CD      
         ,@請求項目単価        
         ,@CHARGE通貨単位CD1   
         ,@CHARGE単価1         
         ,@CHARGE通貨単位CD2   
         ,@CHARGE単価2         
         ,@CHARGE通貨単位CD3   
         ,@CHARGE単価3         
         ,@CHARGE通貨単位CD4   
         ,@CHARGE単価4         
         ,@CHARGE通貨単位CD5   
         ,@CHARGE単価5         
         ,@CHARGE通貨単位CD6   
         ,@CHARGE単価6         
         ,@CHARGE通貨単位CD7   
         ,@CHARGE単価7         
         ,@CHARGE通貨単位CD8   
         ,@CHARGE単価8         
         ,@CHARGE通貨単位CD9   
         ,@CHARGE単価9         
         ,@CHARGE通貨単位CD10  
         ,@CHARGE単価10        
         ,@CHARGE通貨単位CD11  
         ,@CHARGE単価11        
         ,@CHARGE通貨単位CD12  
         ,@CHARGE単価12        
         ,@CHARGE通貨単位CD13  
         ,@CHARGE単価13        
         ,@CHARGE通貨単位CD14  
         ,@CHARGE単価14        
         ,@CHARGE通貨単位CD15  
         ,@CHARGE単価15        
         ,@CHARGE通貨単位CD16  
         ,@CHARGE単価16        
         ,@CHARGE通貨単位CD17  
         ,@CHARGE単価17        
         ,@CHARGE通貨単位CD18  
         ,@CHARGE単価18        
         ,@CHARGE通貨単位CD19  
         ,@CHARGE単価19        
         ,@CHARGE通貨単位CD20  
         ,@CHARGE単価20        
         ,@TTS通貨CD           
         ,@TTS単価             
         ,@BASEFREIGHT通貨CD   
         ,@BASEFREIGHT単価     
         ,@GRI通貨CD           
         ,@GRI単価             
         ,@D_O_CHARGE通貨単位CD
         ,@D_O_CHARGE単価      ;

    WHILE @@FETCH_STATUS = 0
      BEGIN
        SET @JPY_サーチャージ合計 = IIF(@CHARGE通貨単位CD1 = 'JPY', @CHARGE単価1, 0)
                    + IIF(@CHARGE通貨単位CD2  = 'JPY', @CHARGE単価2, 0)
                    + IIF(@CHARGE通貨単位CD3  = 'JPY', @CHARGE単価3, 0)
                    + IIF(@CHARGE通貨単位CD4  = 'JPY', @CHARGE単価4, 0)
                    + IIF(@CHARGE通貨単位CD5  = 'JPY', @CHARGE単価5, 0)
                    + IIF(@CHARGE通貨単位CD6  = 'JPY', @CHARGE単価6, 0)
                    + IIF(@CHARGE通貨単位CD7  = 'JPY', @CHARGE単価7, 0)
                    + IIF(@CHARGE通貨単位CD8  = 'JPY', @CHARGE単価8, 0)
                    + IIF(@CHARGE通貨単位CD9  = 'JPY', @CHARGE単価9, 0)
                    + IIF(@CHARGE通貨単位CD10 = 'JPY', @CHARGE単価10, 0)
                    + IIF(@CHARGE通貨単位CD11 = 'JPY', @CHARGE単価11, 0)
                    + IIF(@CHARGE通貨単位CD12 = 'JPY', @CHARGE単価12, 0)
                    + IIF(@CHARGE通貨単位CD13 = 'JPY', @CHARGE単価13, 0)
                    + IIF(@CHARGE通貨単位CD14 = 'JPY', @CHARGE単価14, 0)
                    + IIF(@CHARGE通貨単位CD15 = 'JPY', @CHARGE単価15, 0)
                    + IIF(@CHARGE通貨単位CD16 = 'JPY', @CHARGE単価16, 0)
                    + IIF(@CHARGE通貨単位CD17 = 'JPY', @CHARGE単価17, 0)
                    + IIF(@CHARGE通貨単位CD18 = 'JPY', @CHARGE単価18, 0)
                    + IIF(@CHARGE通貨単位CD19 = 'JPY', @CHARGE単価19, 0)
                    + IIF(@CHARGE通貨単位CD20 = 'JPY', @CHARGE単価20, 0);

        SET @USD_サーチャージ合計 = IIF(@CHARGE通貨単位CD1 = 'USD', @CHARGE単価1, 0)
                    + IIF(@CHARGE通貨単位CD2  = 'USD', @CHARGE単価2, 0)
                    + IIF(@CHARGE通貨単位CD3  = 'USD', @CHARGE単価3, 0)
                    + IIF(@CHARGE通貨単位CD4  = 'USD', @CHARGE単価4, 0)
                    + IIF(@CHARGE通貨単位CD5  = 'USD', @CHARGE単価5, 0)
                    + IIF(@CHARGE通貨単位CD6  = 'USD', @CHARGE単価6, 0)
                    + IIF(@CHARGE通貨単位CD7  = 'USD', @CHARGE単価7, 0)
                    + IIF(@CHARGE通貨単位CD8  = 'USD', @CHARGE単価8, 0)
                    + IIF(@CHARGE通貨単位CD9  = 'USD', @CHARGE単価9, 0)
                    + IIF(@CHARGE通貨単位CD10 = 'USD', @CHARGE単価10, 0)
                    + IIF(@CHARGE通貨単位CD11 = 'USD', @CHARGE単価11, 0)
                    + IIF(@CHARGE通貨単位CD12 = 'USD', @CHARGE単価12, 0)
                    + IIF(@CHARGE通貨単位CD13 = 'USD', @CHARGE単価13, 0)
                    + IIF(@CHARGE通貨単位CD14 = 'USD', @CHARGE単価14, 0)
                    + IIF(@CHARGE通貨単位CD15 = 'USD', @CHARGE単価15, 0)
                    + IIF(@CHARGE通貨単位CD16 = 'USD', @CHARGE単価16, 0)
                    + IIF(@CHARGE通貨単位CD17 = 'USD', @CHARGE単価17, 0)
                    + IIF(@CHARGE通貨単位CD18 = 'USD', @CHARGE単価18, 0)
                    + IIF(@CHARGE通貨単位CD19 = 'USD', @CHARGE単価19, 0)
                    + IIF(@CHARGE通貨単位CD20 = 'USD', @CHARGE単価20, 0);

/*
        EXECUTE [loopback].[TESTSYSTEM].[dbo].[P_INS_T_SYSTEM_LOG] 1 ,'売上JPY_サーチャージ合計'  ,'' ,''
        EXECUTE [loopback].[TESTSYSTEM].[dbo].[P_INS_T_SYSTEM_LOG] 1 , @JPY_サーチャージ合計  ,'' ,''
        EXECUTE [loopback].[TESTSYSTEM].[dbo].[P_INS_T_SYSTEM_LOG] 1 ,'売上USD_サーチャージ合計'  ,'' ,''
        EXECUTE [loopback].[TESTSYSTEM].[dbo].[P_INS_T_SYSTEM_LOG] 1 , @USD_サーチャージ合計  ,'' ,''
*/
        SET @売上合計概算=@JPY_サーチャージ合計 + (@USD_サーチャージ合計 * @TTS単価) + IIF(@請求項目通貨CD = 'JPY', @請求項目単価 , @請求項目単価  * @TTS単価);
/*
        EXECUTE [loopback].[TESTSYSTEM].[dbo].[P_INS_T_SYSTEM_LOG] 1 ,'@売上合計概算'  ,'' ,''
        EXECUTE [loopback].[TESTSYSTEM].[dbo].[P_INS_T_SYSTEM_LOG] 1 , @売上合計概算  ,'' ,''
*/
        --仕入金額取得処理
        SELECT @RECCNT = COUNT(*)
         FROM T_仕入情報
        WHERE 管理NO = @管理NO;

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
                    + IIF([予備3通貨CD]       = 'JPY',[予備3単価], 0)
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
                    + IIF([予備3通貨CD]       = 'USD',[予備3単価], 0)
                    + IIF([予備4通貨CD]       = 'USD',[予備4単価], 0)
                    + IIF([予備5通貨CD]       = 'USD',[予備5単価], 0)
                    + IIF([予備6通貨CD]       = 'USD',[予備6単価], 0)
                    + IIF([予備7通貨CD]       = 'USD',[予備7単価], 0)
                    + IIF([予備8通貨CD]       = 'USD',[予備8単価], 0)
                    + IIF([予備9通貨CD]       = 'USD',[予備9単価], 0)
                    + IIF([予備10通貨CD]      = 'USD',[予備10単価], 0)
                    + IIF([予備11通貨CD]      = 'USD',[予備11単価], 0) 
           FROM T_仕入情報
          WHERE 管理NO = @管理NO;

            SET @仕入合計概算=@JPY_サーチャージ合計 + (@USD_サーチャージ合計 * @TTS単価) + IIF(@原価項目通貨CD = 'JPY', @原価項目単価, @原価項目単価 * @TTS単価);
/*
            EXECUTE [loopback].[TESTSYSTEM].[dbo].[P_INS_T_SYSTEM_LOG] 1 ,'仕入JPY_サーチャージ合計'  ,'' ,''
            EXECUTE [loopback].[TESTSYSTEM].[dbo].[P_INS_T_SYSTEM_LOG] 1 , @JPY_サーチャージ合計  ,'' ,''
            EXECUTE [loopback].[TESTSYSTEM].[dbo].[P_INS_T_SYSTEM_LOG] 1 ,'仕入USD_サーチャージ合計'  ,'' ,''
            EXECUTE [loopback].[TESTSYSTEM].[dbo].[P_INS_T_SYSTEM_LOG] 1 , @USD_サーチャージ合計  ,'' ,''
        EXECUTE [loopback].[TESTSYSTEM].[dbo].[P_INS_T_SYSTEM_LOG] 1 ,'@仕入合計概算'  ,'' ,''
        EXECUTE [loopback].[TESTSYSTEM].[dbo].[P_INS_T_SYSTEM_LOG] 1 , @仕入合計概算  ,'' ,''
*/
          END --ELSE

--計算・更新処理
       UPDATE T_見積明細情報
          SET  合計概算 = @売上合計概算
              ,粗利     = @売上合計概算-@仕入合計概算
              ,粗利率   = IIF(@売上合計概算 = 0,0,((@売上合計概算-@仕入合計概算)/@売上合計概算))
              ,FGC_LastModifyDate = GETDATE()
        WHERE 見積NO  = @見積NO 
          AND 管理NO =  @管理NO ;
       
/*       
      SET @売価_再計算_合計概算 = @売価_合計概算 - IIF(@売価_GRI通貨CD = 'JPY', @売価_GRI単価, @売価_GRI単価 * @売価_TTS単価)
      SET @売価_再計算_粗利 = @売価_再計算_合計概算 - @合計概算
      SET @売価_再計算_粗利率 = IIF(@売価_再計算_合計概算 = 0,0,(@売価_再計算_粗利/@売価_再計算_合計概算))
*/
       
       

       FETCH NEXT FROM cur
        INTO @見積NO              
            ,@管理NO              
            ,@成約NO              
            ,@成約NO枝番          
            ,@成約NO行            
            ,@請求項目CD          
            ,@請求項目通貨CD      
            ,@請求項目単位CD      
            ,@請求項目単価        
            ,@CHARGE通貨単位CD1   
            ,@CHARGE単価1         
            ,@CHARGE通貨単位CD2   
            ,@CHARGE単価2         
            ,@CHARGE通貨単位CD3   
            ,@CHARGE単価3         
            ,@CHARGE通貨単位CD4   
            ,@CHARGE単価4         
            ,@CHARGE通貨単位CD5   
            ,@CHARGE単価5         
            ,@CHARGE通貨単位CD6   
            ,@CHARGE単価6         
            ,@CHARGE通貨単位CD7   
            ,@CHARGE単価7         
            ,@CHARGE通貨単位CD8   
            ,@CHARGE単価8         
            ,@CHARGE通貨単位CD9   
            ,@CHARGE単価9         
            ,@CHARGE通貨単位CD10  
            ,@CHARGE単価10        
            ,@CHARGE通貨単位CD11  
            ,@CHARGE単価11        
            ,@CHARGE通貨単位CD12  
            ,@CHARGE単価12        
            ,@CHARGE通貨単位CD13  
            ,@CHARGE単価13        
            ,@CHARGE通貨単位CD14  
            ,@CHARGE単価14        
            ,@CHARGE通貨単位CD15  
            ,@CHARGE単価15        
            ,@CHARGE通貨単位CD16  
            ,@CHARGE単価16        
            ,@CHARGE通貨単位CD17  
            ,@CHARGE単価17        
            ,@CHARGE通貨単位CD18  
            ,@CHARGE単価18        
            ,@CHARGE通貨単位CD19  
            ,@CHARGE単価19        
            ,@CHARGE通貨単位CD20  
            ,@CHARGE単価20        
            ,@TTS通貨CD           
            ,@TTS単価             
            ,@BASEFREIGHT通貨CD   
            ,@BASEFREIGHT単価     
            ,@GRI通貨CD           
            ,@GRI単価             
            ,@D_O_CHARGE通貨単位CD
            ,@D_O_CHARGE単価      ;
      END;-- LOOP



  END TRY  
  BEGIN CATCH 
    SET @out_return = 99;  -- 異常終了
    SET @out_message = ERROR_MESSAGE();

  END CATCH;
END;
GO


