USE [testfg]
GO

/****** Object:  StoredProcedure [dbo].[WKWK_MITUMORI_DETAIL_CREATE]    Script Date: 2026/01/20 9:41:08 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[WKWK_MITUMORI_DETAIL_CREATE]
  @in_wk_kanri_no NVARCHAR(36)
, @in_kanri_no NVARCHAR(MAX)
, @in_tanto NVARCHAR(30)    -- ★
, @out_return BIT OUTPUT
, @out_message NVARCHAR(MAX) OUTPUT
AS
BEGIN
  BEGIN TRY

DECLARE @errmsg NVARCHAR(MAX);
set @errmsg = ' @in_wk_kanri_no:     ' +  @in_wk_kanri_no
--EXECUTE [loopback].[TESTSYSTEM].[dbo].[P_INS_T_SYSTEM_LOG] 1 , @errmsg  ,'' ,''

set @errmsg = ' @in_kanri_no:     ' +  @in_kanri_no
--EXECUTE [loopback].[TESTSYSTEM].[dbo].[P_INS_T_SYSTEM_LOG] 1 , @errmsg  ,'' ,''





    -- 一時テーブル_仕入(#TEMP_WK_MITUMORI_DETAIL_CREATE_SIIRE)定義
    IF OBJECT_ID(N'tempdb..#TEMP_WK_MITUMORI_DETAIL_CREATE_SIIRE', N'U') IS NOT NULL
      DROP TABLE #TEMP_WK_MITUMORI_DETAIL_CREATE_SIIRE;
    CREATE TABLE #TEMP_WK_MITUMORI_DETAIL_CREATE_SIIRE(
      No INT  
    , SurchargeCD NVARCHAR(4)
    , SurchargeTuukaTaniCD NVARCHAR(4)
    , SurchargeGenkaTaniCD NVARCHAR(4)
    , SurchargeTanka DECIMAL(12, 0)
    );
    
    -- 一時テーブル_売価(#TEMP_WK_MITUMORI_DETAIL_CREATE_BAIKA)定義
    IF OBJECT_ID(N'tempdb..#TEMP_WK_MITUMORI_DETAIL_CREATE_BAIKA', N'U') IS NOT NULL
      DROP TABLE #TEMP_WK_MITUMORI_DETAIL_CREATE_BAIKA;
    CREATE TABLE #TEMP_WK_MITUMORI_DETAIL_CREATE_BAIKA(
      No INT  
    , SurchargeCD NVARCHAR(4)
    , SurchargeTuukaTaniCD NVARCHAR(4)
    , SurchargeGenkaTaniCD NVARCHAR(4)
    , SurchargeTanka DECIMAL(12, 0)
	--売価更新処理を追加 2025/11/27
	, SurchargeZenkaiTanka DECIMAL(12, 0)
    );
    
    DECLARE @no INT;

    -- カーソル値取得用変数
	-- 仕入
    DECLARE @管理NO NVARCHAR(36);
    DECLARE @処理区分 NVARCHAR(1);
    DECLARE @貨物区分 NVARCHAR(1);
    DECLARE @契約顧客区分 NVARCHAR(1);
    DECLARE @請求先CD NVARCHAR(9);
    DECLARE @成約先状況1 NVARCHAR(50);
    DECLARE @成約先状況2 NVARCHAR(50);
    DECLARE @成約先状況3 NVARCHAR(50);
    DECLARE @成約先状況4 NVARCHAR(50);
    DECLARE @成約先状況5 NVARCHAR(50);
    DECLARE @作業形態CD NVARCHAR(4);
    DECLARE @契約期間開始日 DATE;
    DECLARE @契約期間終了日 DATE;
    DECLARE @原価項目CD NVARCHAR(4);
    DECLARE @原価項目通貨CD NVARCHAR(4);
    DECLARE @原価項目単位CD NVARCHAR(4);
    DECLARE @原価項目単価 DECIMAL(12, 0);
    DECLARE @備考 NVARCHAR(100);
    DECLARE @発地CD NVARCHAR(5);
    DECLARE @船社CD NVARCHAR(3);
    DECLARE @ルートCD NVARCHAR(5);
    DECLARE @着地CD NVARCHAR(5);
    
/* PPCC表示 20241114 H.Kuriyama-S */
    DECLARE @Freight区分 NVARCHAR(2);
/* PPCC表示 20241114 H.Kuriyama-E */
    
    DECLARE @DOCFEECD NVARCHAR(4);
    DECLARE @DOCFEE通貨CD NVARCHAR(4);
    DECLARE @DOCFEE原価CD NVARCHAR(4);
    DECLARE @DOCFEE単価 DECIMAL(12, 0);
    DECLARE @DOCFEE2CD NVARCHAR(4);
    DECLARE @DOCFEE2通貨CD NVARCHAR(4);
    DECLARE @DOCFEE2原価CD NVARCHAR(4);
    DECLARE @DOCFEE2単価 DECIMAL(12, 0);
    DECLARE @THCCD NVARCHAR(4);
    DECLARE @THC通貨CD NVARCHAR(4);
    DECLARE @THC原価CD NVARCHAR(4);
    DECLARE @THC単価 DECIMAL(12, 0);
    DECLARE @LSSCD NVARCHAR(4);
    DECLARE @LSS通貨CD NVARCHAR(4);
    DECLARE @LSS原価CD NVARCHAR(4);
    DECLARE @LSS単価 DECIMAL(12, 0);
    DECLARE @FAFCD NVARCHAR(4);
    DECLARE @FAF通貨CD NVARCHAR(4);
    DECLARE @FAF原価CD NVARCHAR(4);
    DECLARE @FAF単価 DECIMAL(12, 0);
    DECLARE @YASCD NVARCHAR(4);
    DECLARE @YAS通貨CD NVARCHAR(4);
    DECLARE @YAS原価CD NVARCHAR(4);
    DECLARE @YAS単価 DECIMAL(12, 0);
    DECLARE @EBSCD NVARCHAR(4);
    DECLARE @EBS通貨CD NVARCHAR(4);
    DECLARE @EBS原価CD NVARCHAR(4);
    DECLARE @EBS単価 DECIMAL(12, 0);
    DECLARE @CICCD NVARCHAR(4);
    DECLARE @CIC通貨CD NVARCHAR(4);
    DECLARE @CIC原価CD NVARCHAR(4);
    DECLARE @CIC単価 DECIMAL(12, 0);
    DECLARE @EMCCD NVARCHAR(4);
    DECLARE @EMC通貨CD NVARCHAR(4);
    DECLARE @EMC原価CD NVARCHAR(4);
    DECLARE @EMC単価 DECIMAL(12, 0);
    DECLARE @PCSCD NVARCHAR(4);
    DECLARE @PCS通貨CD NVARCHAR(4);
    DECLARE @PCS原価CD NVARCHAR(4);
    DECLARE @PCS単価 DECIMAL(12, 0);
    DECLARE @OBSCD NVARCHAR(4);
    DECLARE @OBS通貨CD NVARCHAR(4);
    DECLARE @OBS原価CD NVARCHAR(4);
    DECLARE @OBS単価 DECIMAL(12, 0);
    DECLARE @PSFCD NVARCHAR(4);
    DECLARE @PSF通貨CD NVARCHAR(4);
    DECLARE @PSF原価CD NVARCHAR(4);
    DECLARE @PSF単価 DECIMAL(12, 0);
    DECLARE @PSSCD NVARCHAR(4);
    DECLARE @PSS通貨CD NVARCHAR(4);
    DECLARE @PSS原価CD NVARCHAR(4);
    DECLARE @PSS単価 DECIMAL(12, 0);
    DECLARE @SEALFEECD NVARCHAR(4);
    DECLARE @SEALFEE通貨CD NVARCHAR(4);
    DECLARE @SEALFEE原価CD NVARCHAR(4);
    DECLARE @SEALFEE単価 DECIMAL(12, 0);
    DECLARE @CMLCD NVARCHAR(4);
    DECLARE @CML通貨CD NVARCHAR(4);
    DECLARE @CML原価CD NVARCHAR(4);
    DECLARE @CML単価 DECIMAL(12, 0);
    DECLARE @AMSCD NVARCHAR(4);
    DECLARE @AMS通貨CD NVARCHAR(4);
    DECLARE @AMS原価CD NVARCHAR(4);
    DECLARE @AMS単価 DECIMAL(12, 0);
    DECLARE @EFFCD NVARCHAR(4);
    DECLARE @EFF通貨CD NVARCHAR(4);
    DECLARE @EFF原価CD NVARCHAR(4);
    DECLARE @EFF単価 DECIMAL(12, 0);
    DECLARE @CAFCD NVARCHAR(4);
    DECLARE @CAF通貨CD NVARCHAR(4);
    DECLARE @CAF原価CD NVARCHAR(4);
    DECLARE @CAF単価 DECIMAL(12, 0);
    DECLARE @CRCCD NVARCHAR(4);
    DECLARE @CRC通貨CD NVARCHAR(4);
    DECLARE @CRC原価CD NVARCHAR(4);
    DECLARE @CRC単価 DECIMAL(12, 0);
    DECLARE @T_SCD NVARCHAR(4);
    DECLARE @T_S通貨CD NVARCHAR(4);
    DECLARE @T_S原価CD NVARCHAR(4);
    DECLARE @T_S単価 DECIMAL(12, 0);
    DECLARE @ADDITIONALCD NVARCHAR(4);
    DECLARE @ADDITIONAL通貨CD NVARCHAR(4);
    DECLARE @ADDITIONAL原価CD NVARCHAR(4);
    DECLARE @ADDITIONAL単価 DECIMAL(12, 0);
    DECLARE @HDSCD NVARCHAR(4);
    DECLARE @HDS通貨CD NVARCHAR(4);
    DECLARE @HDS原価CD NVARCHAR(4);
    DECLARE @HDS単価 DECIMAL(12, 0);
    DECLARE @D_O交換費用2CD NVARCHAR(4);
    DECLARE @D_O交換費用2通貨CD NVARCHAR(4);
    DECLARE @D_O交換費用2原価CD NVARCHAR(4);
    DECLARE @D_O交換費用2単価 DECIMAL(12, 0);
    DECLARE @EMC2CD NVARCHAR(4);
    DECLARE @EMC2通貨CD NVARCHAR(4);
    DECLARE @EMC2原価CD NVARCHAR(4);
    DECLARE @EMC2単価 DECIMAL(12, 0);
    DECLARE @FAF_YAS_EBSCD NVARCHAR(4);
    DECLARE @FAF_YAS_EBS通貨CD NVARCHAR(4);
    DECLARE @FAF_YAS_EBS原価CD NVARCHAR(4);
    DECLARE @FAF_YAS_EBS単価 DECIMAL(12, 0);
    DECLARE @SPCGCD NVARCHAR(4);
    DECLARE @SPCG通貨CD NVARCHAR(4);
    DECLARE @SPCG原価CD NVARCHAR(4);
    DECLARE @SPCG単価 DECIMAL(12, 0);
    DECLARE @予備4CD NVARCHAR(4);
    DECLARE @予備4通貨CD NVARCHAR(4);
    DECLARE @予備4原価CD NVARCHAR(4);
    DECLARE @予備4単価 DECIMAL(12, 0);
    DECLARE @予備5CD NVARCHAR(4);
    DECLARE @予備5通貨CD NVARCHAR(4);
    DECLARE @予備5原価CD NVARCHAR(4);
    DECLARE @予備5単価 DECIMAL(12, 0);
    DECLARE @予備6CD NVARCHAR(4);
    DECLARE @予備6通貨CD NVARCHAR(4);
    DECLARE @予備6原価CD NVARCHAR(4);
    DECLARE @予備6単価 DECIMAL(12, 0);
    DECLARE @予備7CD NVARCHAR(4);
    DECLARE @予備7通貨CD NVARCHAR(4);
    DECLARE @予備7原価CD NVARCHAR(4);
    DECLARE @予備7単価 DECIMAL(12, 0);
    DECLARE @予備8CD NVARCHAR(4);
    DECLARE @予備8通貨CD NVARCHAR(4);
    DECLARE @予備8原価CD NVARCHAR(4);
    DECLARE @予備8単価 DECIMAL(12, 0);
    DECLARE @予備9CD NVARCHAR(4);
    DECLARE @予備9通貨CD NVARCHAR(4);
    DECLARE @予備9原価CD NVARCHAR(4);
    DECLARE @予備9単価 DECIMAL(12, 0);
    DECLARE @予備10CD NVARCHAR(4);
    DECLARE @予備10通貨CD NVARCHAR(4);
    DECLARE @予備10原価CD NVARCHAR(4);
    DECLARE @予備10単価 DECIMAL(12, 0);
    DECLARE @予備11CD NVARCHAR(4);
    DECLARE @予備11通貨CD NVARCHAR(4);
    DECLARE @予備11原価CD NVARCHAR(4);
    DECLARE @予備11単価 DECIMAL(12, 0);
    DECLARE @FreeTime NVARCHAR(10);
    DECLARE @FreeTime備考 NVARCHAR(100);
    DECLARE @外貨合計 DECIMAL(12, 0);
    DECLARE @円合計 DECIMAL(12, 0);
	DECLARE @合計概算 DECIMAL(12, 0);
    -- 売価
    DECLARE @売価_備考 NVARCHAR(100);
    DECLARE @売価_DOCFEECD NVARCHAR(4);
    DECLARE @売価_DOCFEE通貨CD NVARCHAR(4);
    DECLARE @売価_DOCFEE原価CD NVARCHAR(4);
    DECLARE @売価_DOCFEE単価 DECIMAL(12, 0);
    DECLARE @売価_DOCFEE2CD NVARCHAR(4);
    DECLARE @売価_DOCFEE2通貨CD NVARCHAR(4);
    DECLARE @売価_DOCFEE2原価CD NVARCHAR(4);
    DECLARE @売価_DOCFEE2単価 DECIMAL(12, 0);
    DECLARE @売価_THCCD NVARCHAR(4);
    DECLARE @売価_THC通貨CD NVARCHAR(4);
    DECLARE @売価_THC原価CD NVARCHAR(4);
    DECLARE @売価_THC単価 DECIMAL(12, 0);
    DECLARE @売価_LSSCD NVARCHAR(4);
    DECLARE @売価_LSS通貨CD NVARCHAR(4);
    DECLARE @売価_LSS原価CD NVARCHAR(4);
    DECLARE @売価_LSS単価 DECIMAL(12, 0);
    DECLARE @売価_FAFCD NVARCHAR(4);
    DECLARE @売価_FAF通貨CD NVARCHAR(4);
    DECLARE @売価_FAF原価CD NVARCHAR(4);
    DECLARE @売価_FAF単価 DECIMAL(12, 0);
    DECLARE @売価_YASCD NVARCHAR(4);
    DECLARE @売価_YAS通貨CD NVARCHAR(4);
    DECLARE @売価_YAS原価CD NVARCHAR(4);
    DECLARE @売価_YAS単価 DECIMAL(12, 0);
    DECLARE @売価_EBSCD NVARCHAR(4);
    DECLARE @売価_EBS通貨CD NVARCHAR(4);
    DECLARE @売価_EBS原価CD NVARCHAR(4);
    DECLARE @売価_EBS単価 DECIMAL(12, 0);
    DECLARE @売価_CICCD NVARCHAR(4);
    DECLARE @売価_CIC通貨CD NVARCHAR(4);
    DECLARE @売価_CIC原価CD NVARCHAR(4);
    DECLARE @売価_CIC単価 DECIMAL(12, 0);
    DECLARE @売価_EMCCD NVARCHAR(4);
    DECLARE @売価_EMC通貨CD NVARCHAR(4);
    DECLARE @売価_EMC原価CD NVARCHAR(4);
    DECLARE @売価_EMC単価 DECIMAL(12, 0);
    DECLARE @売価_PCSCD NVARCHAR(4);
    DECLARE @売価_PCS通貨CD NVARCHAR(4);
    DECLARE @売価_PCS原価CD NVARCHAR(4);
    DECLARE @売価_PCS単価 DECIMAL(12, 0);
    DECLARE @売価_OBSCD NVARCHAR(4);
    DECLARE @売価_OBS通貨CD NVARCHAR(4);
    DECLARE @売価_OBS原価CD NVARCHAR(4);
    DECLARE @売価_OBS単価 DECIMAL(12, 0);
    DECLARE @売価_PSFCD NVARCHAR(4);
    DECLARE @売価_PSF通貨CD NVARCHAR(4);
    DECLARE @売価_PSF原価CD NVARCHAR(4);
    DECLARE @売価_PSF単価 DECIMAL(12, 0);
    DECLARE @売価_PSSCD NVARCHAR(4);
    DECLARE @売価_PSS通貨CD NVARCHAR(4);
    DECLARE @売価_PSS原価CD NVARCHAR(4);
    DECLARE @売価_PSS単価 DECIMAL(12, 0);
    DECLARE @売価_SEALFEECD NVARCHAR(4);
    DECLARE @売価_SEALFEE通貨CD NVARCHAR(4);
    DECLARE @売価_SEALFEE原価CD NVARCHAR(4);
    DECLARE @売価_SEALFEE単価 DECIMAL(12, 0);
    DECLARE @売価_CMLCD NVARCHAR(4);
    DECLARE @売価_CML通貨CD NVARCHAR(4);
    DECLARE @売価_CML原価CD NVARCHAR(4);
    DECLARE @売価_CML単価 DECIMAL(12, 0);
    DECLARE @売価_AMSCD NVARCHAR(4);
    DECLARE @売価_AMS通貨CD NVARCHAR(4);
    DECLARE @売価_AMS原価CD NVARCHAR(4);
    DECLARE @売価_AMS単価 DECIMAL(12, 0);
    DECLARE @売価_EFFCD NVARCHAR(4);
    DECLARE @売価_EFF通貨CD NVARCHAR(4);
    DECLARE @売価_EFF原価CD NVARCHAR(4);
    DECLARE @売価_EFF単価 DECIMAL(12, 0);
    DECLARE @売価_CAFCD NVARCHAR(4);
    DECLARE @売価_CAF通貨CD NVARCHAR(4);
    DECLARE @売価_CAF原価CD NVARCHAR(4);
    DECLARE @売価_CAF単価 DECIMAL(12, 0);
    DECLARE @売価_CRCCD NVARCHAR(4);
    DECLARE @売価_CRC通貨CD NVARCHAR(4);
    DECLARE @売価_CRC原価CD NVARCHAR(4);
    DECLARE @売価_CRC単価 DECIMAL(12, 0);
    DECLARE @売価_T_SCD NVARCHAR(4);
    DECLARE @売価_T_S通貨CD NVARCHAR(4);
    DECLARE @売価_T_S原価CD NVARCHAR(4);
    DECLARE @売価_T_S単価 DECIMAL(12, 0);
    DECLARE @売価_ADDITIONALCD NVARCHAR(4);
    DECLARE @売価_ADDITIONAL通貨CD NVARCHAR(4);
    DECLARE @売価_ADDITIONAL原価CD NVARCHAR(4);
    DECLARE @売価_ADDITIONAL単価 DECIMAL(12, 0);
    DECLARE @売価_HDSCD NVARCHAR(4);
    DECLARE @売価_HDS通貨CD NVARCHAR(4);
    DECLARE @売価_HDS原価CD NVARCHAR(4);
    DECLARE @売価_HDS単価 DECIMAL(12, 0);
    DECLARE @売価_D_O交換費用2CD NVARCHAR(4);
    DECLARE @売価_D_O交換費用2通貨CD NVARCHAR(4);
    DECLARE @売価_D_O交換費用2原価CD NVARCHAR(4);
    DECLARE @売価_D_O交換費用2単価 DECIMAL(12, 0);
    DECLARE @売価_EMC2CD NVARCHAR(4);
    DECLARE @売価_EMC2通貨CD NVARCHAR(4);
    DECLARE @売価_EMC2原価CD NVARCHAR(4);
    DECLARE @売価_EMC2単価 DECIMAL(12, 0);
    DECLARE @売価_FAF_YAS_EBSCD NVARCHAR(4);
    DECLARE @売価_FAF_YAS_EBS通貨CD NVARCHAR(4);
    DECLARE @売価_FAF_YAS_EBS原価CD NVARCHAR(4);
    DECLARE @売価_FAF_YAS_EBS単価 DECIMAL(12, 0);
    DECLARE @売価_SPCGCD NVARCHAR(4);
    DECLARE @売価_SPCG通貨CD NVARCHAR(4);
    DECLARE @売価_SPCG原価CD NVARCHAR(4);
    DECLARE @売価_SPCG単価 DECIMAL(12, 0);
    DECLARE @売価_予備4CD NVARCHAR(4);
    DECLARE @売価_予備4通貨CD NVARCHAR(4);
    DECLARE @売価_予備4原価CD NVARCHAR(4);
    DECLARE @売価_予備4単価 DECIMAL(12, 0);
    DECLARE @売価_予備5CD NVARCHAR(4);
    DECLARE @売価_予備5通貨CD NVARCHAR(4);
    DECLARE @売価_予備5原価CD NVARCHAR(4);
    DECLARE @売価_予備5単価 DECIMAL(12, 0);
    DECLARE @売価_予備6CD NVARCHAR(4);
    DECLARE @売価_予備6通貨CD NVARCHAR(4);
    DECLARE @売価_予備6原価CD NVARCHAR(4);
    DECLARE @売価_予備6単価 DECIMAL(12, 0);
    DECLARE @売価_予備7CD NVARCHAR(4);
    DECLARE @売価_予備7通貨CD NVARCHAR(4);
    DECLARE @売価_予備7原価CD NVARCHAR(4);
    DECLARE @売価_予備7単価 DECIMAL(12, 0);
    DECLARE @売価_予備8CD NVARCHAR(4);
    DECLARE @売価_予備8通貨CD NVARCHAR(4);
    DECLARE @売価_予備8原価CD NVARCHAR(4);
    DECLARE @売価_予備8単価 DECIMAL(12, 0);
    DECLARE @売価_予備9CD NVARCHAR(4);
    DECLARE @売価_予備9通貨CD NVARCHAR(4);
    DECLARE @売価_予備9原価CD NVARCHAR(4);
    DECLARE @売価_予備9単価 DECIMAL(12, 0);
    DECLARE @売価_予備10CD NVARCHAR(4);
    DECLARE @売価_予備10通貨CD NVARCHAR(4);
    DECLARE @売価_予備10原価CD NVARCHAR(4);
    DECLARE @売価_予備10単価 DECIMAL(12, 0);
    DECLARE @売価_予備11CD NVARCHAR(4);
    DECLARE @売価_予備11通貨CD NVARCHAR(4);
    DECLARE @売価_予備11原価CD NVARCHAR(4);
    DECLARE @売価_予備11単価 DECIMAL(12, 0);
	DECLARE @売価_BASEFREIGHT通貨CD NVARCHAR(4);
    DECLARE @売価_BASEFREIGHT単価 DECIMAL(12, 0);
	DECLARE @売価_GRI通貨CD NVARCHAR(4);
    DECLARE @売価_GRI単価 DECIMAL(12, 0);
	DECLARE @売価_TTS通貨CD NVARCHAR(4);
    DECLARE @売価_TTS単価 DECIMAL(12, 0);
    DECLARE @売価_合計概算 DECIMAL(12, 0);
    DECLARE @売価_粗利 DECIMAL(12, 0);
    DECLARE @売価_粗利率 DECIMAL(5, 2);
	DECLARE @売価_サーチャージ改定日 date;
/* 20240827 売価の合計概算GRIから単価分をマイナスし、売価粗利と売価粗利率を再計算  kuriyama-S */
/* 20240827 格納用変数の定義 */
    DECLARE @売価_再計算_合計概算 DECIMAL(12, 0);
    DECLARE @売価_再計算_粗利 DECIMAL(12, 0);
    DECLARE @売価_再計算_粗利率 DECIMAL(5, 2);
    DECLARE @売価_再計算_GRI単価 DECIMAL(12, 0);
/* 20240827 売価の合計概算GRIから単価分をマイナスし、売価粗利と売価粗利率を再計算 kuriyama-E */
	-- サーチャージ判定フラグ
    DECLARE @DOCFEEFLG INT;
    DECLARE @DOCFEE2FLG INT;
    DECLARE @THCFLG INT;
    DECLARE @LSSFLG INT;
    DECLARE @FAFFLG INT;
    DECLARE @YASFLG INT;
    DECLARE @EBSFLG INT;
    DECLARE @CICFLG INT;
    DECLARE @EMCFLG INT;
    DECLARE @PCSFLG INT;
    DECLARE @OBSFLG INT;
    DECLARE @PSFFLG INT;
    DECLARE @PSSFLG INT;
    DECLARE @SEALFEEFLG INT;
    DECLARE @CMLFLG INT;
    DECLARE @AMSFLG INT;
    DECLARE @EFFFLG INT;
    DECLARE @CAFFLG INT;
    DECLARE @CRCFLG INT;
    DECLARE @T_SFLG INT;
    DECLARE @ADDITIONALFLG INT;
    DECLARE @HDSFLG INT;
    DECLARE @D_O交換費用FLG INT;
    DECLARE @EMC2FLG INT;
    DECLARE @FAF_YAS_EBSFLG INT;
    DECLARE @SPCGFLG INT;
    DECLARE @予備4FLG INT;
    DECLARE @予備5FLG INT;
    DECLARE @予備6FLG INT;
    DECLARE @予備7FLG INT;
    DECLARE @予備8FLG INT;
    DECLARE @予備9FLG INT;
    DECLARE @予備10FLG INT;
    DECLARE @予備11FLG INT;

	DECLARE @WKWK_管理NO NVARCHAR(36);
    
	--売価更新処理を追加 2025/11/27 Totec-S
    -- 売価(前回)
    DECLARE @売価_DOCFEE単価_前回 DECIMAL(12, 0);
    DECLARE @売価_DOCFEE2単価_前回 DECIMAL(12, 0);
    DECLARE @売価_THC単価_前回 DECIMAL(12, 0);
    DECLARE @売価_LSS単価_前回 DECIMAL(12, 0);
    DECLARE @売価_FAF単価_前回 DECIMAL(12, 0);
    DECLARE @売価_YAS単価_前回 DECIMAL(12, 0);
    DECLARE @売価_EBS単価_前回 DECIMAL(12, 0);
    DECLARE @売価_CIC単価_前回 DECIMAL(12, 0);
    DECLARE @売価_EMC単価_前回 DECIMAL(12, 0);
    DECLARE @売価_PCS単価_前回 DECIMAL(12, 0);
    DECLARE @売価_OBS単価_前回 DECIMAL(12, 0);
    DECLARE @売価_PSF単価_前回 DECIMAL(12, 0);
    DECLARE @売価_PSS単価_前回 DECIMAL(12, 0);
    DECLARE @売価_SEALFEE単価_前回 DECIMAL(12, 0);
    DECLARE @売価_CML単価_前回 DECIMAL(12, 0);
    DECLARE @売価_AMS単価_前回 DECIMAL(12, 0);
    DECLARE @売価_EFF単価_前回 DECIMAL(12, 0);
    DECLARE @売価_CAF単価_前回 DECIMAL(12, 0);
    DECLARE @売価_CRC単価_前回 DECIMAL(12, 0);
    DECLARE @売価_T_S単価_前回 DECIMAL(12, 0);
    DECLARE @売価_ADDITIONAL単価_前回 DECIMAL(12, 0);
    DECLARE @売価_HDS単価_前回 DECIMAL(12, 0);
    DECLARE @売価_D_O交換費用2単価_前回 DECIMAL(12, 0);
    DECLARE @売価_EMC2単価_前回 DECIMAL(12, 0);
    DECLARE @売価_FAF_YAS_EBS単価_前回 DECIMAL(12, 0);
    DECLARE @売価_SPCG単価_前回 DECIMAL(12, 0);
    DECLARE @売価_予備4単価_前回 DECIMAL(12, 0);
    DECLARE @売価_予備5単価_前回 DECIMAL(12, 0);
    DECLARE @売価_予備6単価_前回 DECIMAL(12, 0);
    DECLARE @売価_予備7単価_前回 DECIMAL(12, 0);
    DECLARE @売価_予備8単価_前回 DECIMAL(12, 0);
    DECLARE @売価_予備9単価_前回 DECIMAL(12, 0);
    DECLARE @売価_予備10単価_前回 DECIMAL(12, 0);
    DECLARE @売価_予備11単価_前回 DECIMAL(12, 0);
	DECLARE @売価_GRI単価_前回 DECIMAL(12, 0);
    DECLARE @売価_BASEFREIGHT単価_前回 DECIMAL(12, 0);
    DECLARE @売価_TTS単価_前回 DECIMAL(12, 0);

	--売価更新処理を追加 2025/11/27 Totec-S
	-- サーチャージャー毎のCDと単価の保持用テーブル
	DECLARE @TankaItems TABLE (
		項目名      sysname,
		CD          nvarchar(4),
		単価        decimal(12,0),
		WKWK_管理NO nvarchar(MAX),
		WK_管理NO nvarchar(MAX),
		管理NO nvarchar(MAX),
		仕入売価 nvarchar(5)
	);
	--売価更新処理を追加 2025/11/27 Totec-E

	-- サーチャージ情報の存在判定
     SELECT
       @DOCFEEFLG      = CASE WHEN MAX(BAIKA.DOCFEECD) IN (SELECT 請求項目コード FROM M_SB_請求項目 WHERE 請求項目分類CD1 = '3000' AND 請求項目正式名 NOT LIKE '%使用不可%') AND COUNT(SI_SB.DOCFEE単価)+COUNT(BAIKA.DOCFEE単価) >0  THEN 1 ELSE 0 END
     , @DOCFEE2FLG     = CASE WHEN MAX(BAIKA.[DOCFEE※CD]) IN (SELECT 請求項目コード FROM M_SB_請求項目 WHERE 請求項目分類CD1 = '3000' AND 請求項目正式名 NOT LIKE '%使用不可%') AND COUNT(SI_SB.[DOCFEE※単価])+COUNT(BAIKA.[DOCFEE※単価]) >0 THEN 1 ELSE 0 END
     , @THCFLG         = CASE WHEN MAX(BAIKA.THCCD) IN (SELECT 請求項目コード FROM M_SB_請求項目 WHERE 請求項目分類CD1 = '3000' AND 請求項目正式名 NOT LIKE '%使用不可%') AND COUNT(SI_SB.THC単価)+COUNT(BAIKA.THC単価)>0 THEN 1 ELSE 0 END
     , @LSSFLG         = CASE WHEN MAX(BAIKA.LSSCD) IN (SELECT 請求項目コード FROM M_SB_請求項目 WHERE 請求項目分類CD1 = '3000' AND 請求項目正式名 NOT LIKE '%使用不可%') AND COUNT(SI_SB.LSS単価)+COUNT(BAIKA.LSS単価)>0 THEN 1 ELSE 0 END
     , @FAFFLG         = CASE WHEN MAX(BAIKA.FAFCD) IN (SELECT 請求項目コード FROM M_SB_請求項目 WHERE 請求項目分類CD1 = '3000' AND 請求項目正式名 NOT LIKE '%使用不可%') AND COUNT(SI_SB.FAF単価)+COUNT(BAIKA.FAF単価)>0 THEN 1 ELSE 0 END
     , @YASFLG         = CASE WHEN MAX(BAIKA.YASCD) IN (SELECT 請求項目コード FROM M_SB_請求項目 WHERE 請求項目分類CD1 = '3000' AND 請求項目正式名 NOT LIKE '%使用不可%') AND COUNT(SI_SB.YAS単価)+COUNT(BAIKA.YAS単価)>0 THEN 1 ELSE 0 END
     , @EBSFLG         = CASE WHEN MAX(BAIKA.EBSCD) IN (SELECT 請求項目コード FROM M_SB_請求項目 WHERE 請求項目分類CD1 = '3000' AND 請求項目正式名 NOT LIKE '%使用不可%') AND COUNT(SI_SB.EBS単価)+COUNT(BAIKA.EBS単価)>0 THEN 1 ELSE 0 END
     , @CICFLG         = CASE WHEN MAX(BAIKA.CICCD) IN (SELECT 請求項目コード FROM M_SB_請求項目 WHERE 請求項目分類CD1 = '3000' AND 請求項目正式名 NOT LIKE '%使用不可%') AND COUNT(SI_SB.CIC単価)+COUNT(BAIKA.CIC単価)>0 THEN 1 ELSE 0 END
     , @EMCFLG         = CASE WHEN MAX(BAIKA.EMCCD) IN (SELECT 請求項目コード FROM M_SB_請求項目 WHERE 請求項目分類CD1 = '3000' AND 請求項目正式名 NOT LIKE '%使用不可%') AND COUNT(SI_SB.EMC単価)+COUNT(BAIKA.EMC単価)>0 THEN 1 ELSE 0 END
     , @PCSFLG         = CASE WHEN MAX(BAIKA.PCSCD) IN (SELECT 請求項目コード FROM M_SB_請求項目 WHERE 請求項目分類CD1 = '3000' AND 請求項目正式名 NOT LIKE '%使用不可%') AND COUNT(SI_SB.PCS単価)+COUNT(BAIKA.PCS単価)>0 THEN 1 ELSE 0 END
     , @OBSFLG         = CASE WHEN MAX(BAIKA.OBSCD) IN (SELECT 請求項目コード FROM M_SB_請求項目 WHERE 請求項目分類CD1 = '3000' AND 請求項目正式名 NOT LIKE '%使用不可%') AND COUNT(SI_SB.OBS単価)+COUNT(BAIKA.OBS単価)>0 THEN 1 ELSE 0 END
     , @PSFFLG         = CASE WHEN MAX(BAIKA.PSFCD) IN (SELECT 請求項目コード FROM M_SB_請求項目 WHERE 請求項目分類CD1 = '3000' AND 請求項目正式名 NOT LIKE '%使用不可%') AND COUNT(SI_SB.PSF単価)+COUNT(BAIKA.PSF単価)>0 THEN 1 ELSE 0 END
     , @PSSFLG         = CASE WHEN MAX(BAIKA.PSSCD) IN (SELECT 請求項目コード FROM M_SB_請求項目 WHERE 請求項目分類CD1 = '3000' AND 請求項目正式名 NOT LIKE '%使用不可%') AND COUNT(SI_SB.PSS単価)+COUNT(BAIKA.PSS単価)>0 THEN 1 ELSE 0 END
     , @SEALFEEFLG     = CASE WHEN MAX(BAIKA.SEALFEECD) IN (SELECT 請求項目コード FROM M_SB_請求項目 WHERE 請求項目分類CD1 = '3000' AND 請求項目正式名 NOT LIKE '%使用不可%') AND COUNT(SI_SB.SEALFEE単価)+COUNT(BAIKA.SEALFEE単価)>0 THEN 1 ELSE 0 END
     , @CMLFLG         = CASE WHEN MAX(BAIKA.CMLCD) IN (SELECT 請求項目コード FROM M_SB_請求項目 WHERE 請求項目分類CD1 = '3000' AND 請求項目正式名 NOT LIKE '%使用不可%') AND COUNT(SI_SB.CML単価)+COUNT(BAIKA.CML単価)>0 THEN 1 ELSE 0 END
     , @AMSFLG         = CASE WHEN MAX(BAIKA.AMSCD) IN (SELECT 請求項目コード FROM M_SB_請求項目 WHERE 請求項目分類CD1 = '3000' AND 請求項目正式名 NOT LIKE '%使用不可%') AND COUNT(SI_SB.AMS単価)+COUNT(BAIKA.AMS単価)>0 THEN 1 ELSE 0 END
     , @EFFFLG         = CASE WHEN MAX(BAIKA.EFFCD) IN (SELECT 請求項目コード FROM M_SB_請求項目 WHERE 請求項目分類CD1 = '3000' AND 請求項目正式名 NOT LIKE '%使用不可%') AND COUNT(SI_SB.EFF単価)+COUNT(BAIKA.EFF単価)>0 THEN 1 ELSE 0 END
     , @CAFFLG         = CASE WHEN MAX(BAIKA.CAFCD) IN (SELECT 請求項目コード FROM M_SB_請求項目 WHERE 請求項目分類CD1 = '3000' AND 請求項目正式名 NOT LIKE '%使用不可%') AND COUNT(SI_SB.CAF単価)+COUNT(BAIKA.CAF単価)>0 THEN 1 ELSE 0 END
     , @CRCFLG         = CASE WHEN MAX(BAIKA.CRCCD) IN (SELECT 請求項目コード FROM M_SB_請求項目 WHERE 請求項目分類CD1 = '3000' AND 請求項目正式名 NOT LIKE '%使用不可%') AND COUNT(SI_SB.CRC単価)+COUNT(BAIKA.CRC単価)>0 THEN 1 ELSE 0 END
     , @T_SFLG         = CASE WHEN MAX(BAIKA.T_SCD) IN (SELECT 請求項目コード FROM M_SB_請求項目 WHERE 請求項目分類CD1 = '3000' AND 請求項目正式名 NOT LIKE '%使用不可%') AND COUNT(SI_SB.T_S単価)+COUNT(BAIKA.T_S単価)>0 THEN 1 ELSE 0 END
     , @ADDITIONALFLG  = CASE WHEN MAX(BAIKA.ADDITIONALCD) IN (SELECT 請求項目コード FROM M_SB_請求項目 WHERE 請求項目分類CD1 = '3000' AND 請求項目正式名 NOT LIKE '%使用不可%') AND COUNT(SI_SB.ADDITIONAL単価)+COUNT(BAIKA.ADDITIONAL単価)>0 THEN 1 ELSE 0 END
     , @HDSFLG         = CASE WHEN MAX(BAIKA.HDSCD) IN (SELECT 請求項目コード FROM M_SB_請求項目 WHERE 請求項目分類CD1 = '3000' AND 請求項目正式名 NOT LIKE '%使用不可%') AND COUNT(SI_SB.HDS単価)+COUNT(BAIKA.HDS単価)>0 THEN 1 ELSE 0 END
     , @D_O交換費用FLG = CASE WHEN MAX(BAIKA.[D_O交換費用※CD]) IN (SELECT 請求項目コード FROM M_SB_請求項目 WHERE 請求項目分類CD1 = '3000' AND 請求項目正式名 NOT LIKE '%使用不可%') AND COUNT(SI_SB.[D_O交換費用※単価])+COUNT(BAIKA.[D_O交換費用※単価])>0 THEN 1 ELSE 0 END
     , @EMC2FLG        = CASE WHEN MAX(BAIKA.[EMC※CD]) IN (SELECT 請求項目コード FROM M_SB_請求項目 WHERE 請求項目分類CD1 = '3000' AND 請求項目正式名 NOT LIKE '%使用不可%') AND COUNT(SI_SB.[EMC※単価])+COUNT(BAIKA.[EMC※単価])>0 THEN 1 ELSE 0 END
     , @FAF_YAS_EBSFLG = CASE WHEN MAX(BAIKA.FAF_YAS_EBSCD) IN (SELECT 請求項目コード FROM M_SB_請求項目 WHERE 請求項目分類CD1 = '3000' AND 請求項目正式名 NOT LIKE '%使用不可%') AND COUNT(SI_SB.FAF_YAS_EBS単価)+COUNT(BAIKA.FAF_YAS_EBS単価)>0 THEN 1 ELSE 0 END
     , @SPCGFLG       = CASE WHEN MAX(BAIKA.SPCGCD) IN (SELECT 請求項目コード FROM M_SB_請求項目 WHERE 請求項目分類CD1 = '3000' AND 請求項目正式名 NOT LIKE '%使用不可%') AND COUNT(SI_SB.SPCG単価)+COUNT(BAIKA.SPCG単価)>0 THEN 1 ELSE 0 END
     , @予備4FLG       = CASE WHEN MAX(BAIKA.予備4CD) IN (SELECT 請求項目コード FROM M_SB_請求項目 WHERE 請求項目分類CD1 = '3000' AND 請求項目正式名 NOT LIKE '%使用不可%') AND COUNT(SI_SB.予備4単価)+COUNT(BAIKA.予備4単価)>0 THEN 1 ELSE 0 END
     , @予備5FLG       = CASE WHEN MAX(BAIKA.予備5CD) IN (SELECT 請求項目コード FROM M_SB_請求項目 WHERE 請求項目分類CD1 = '3000' AND 請求項目正式名 NOT LIKE '%使用不可%') AND COUNT(SI_SB.予備5単価)+COUNT(BAIKA.予備5単価)>0 THEN 1 ELSE 0 END
     , @予備6FLG       = CASE WHEN MAX(BAIKA.予備6CD) IN (SELECT 請求項目コード FROM M_SB_請求項目 WHERE 請求項目分類CD1 = '3000' AND 請求項目正式名 NOT LIKE '%使用不可%') AND COUNT(SI_SB.予備6単価)+COUNT(BAIKA.予備6単価)>0 THEN 1 ELSE 0 END
     , @予備7FLG       = CASE WHEN MAX(BAIKA.予備7CD) IN (SELECT 請求項目コード FROM M_SB_請求項目 WHERE 請求項目分類CD1 = '3000' AND 請求項目正式名 NOT LIKE '%使用不可%') AND COUNT(SI_SB.予備7単価)+COUNT(BAIKA.予備7単価)>0 THEN 1 ELSE 0 END
     , @予備8FLG       = CASE WHEN MAX(BAIKA.予備8CD) IN (SELECT 請求項目コード FROM M_SB_請求項目 WHERE 請求項目分類CD1 = '3000' AND 請求項目正式名 NOT LIKE '%使用不可%') AND COUNT(SI_SB.予備8単価)+COUNT(BAIKA.予備8単価)>0 THEN 1 ELSE 0 END
     , @予備9FLG       = CASE WHEN MAX(BAIKA.予備9CD) IN (SELECT 請求項目コード FROM M_SB_請求項目 WHERE 請求項目分類CD1 = '3000' AND 請求項目正式名 NOT LIKE '%使用不可%') AND COUNT(SI_SB.予備9単価)+COUNT(BAIKA.予備9単価)>0 THEN 1 ELSE 0 END
     , @予備10FLG      = CASE WHEN MAX(BAIKA.予備10CD) IN (SELECT 請求項目コード FROM M_SB_請求項目 WHERE 請求項目分類CD1 = '3000' AND 請求項目正式名 NOT LIKE '%使用不可%') AND COUNT(SI_SB.予備10単価)+COUNT(BAIKA.予備10単価)>0 THEN 1 ELSE 0 END
     , @予備11FLG      = CASE WHEN MAX(BAIKA.予備11CD) IN (SELECT 請求項目コード FROM M_SB_請求項目 WHERE 請求項目分類CD1 = '3000' AND 請求項目正式名 NOT LIKE '%使用不可%') AND COUNT(SI_SB.予備11単価)+COUNT(BAIKA.予備11単価)>0 THEN 1 ELSE 0 END
     FROM
       T_仕入SB連携情報 SI_SB
       INNER JOIN T_売価情報 BAIKA
         ON SI_SB.管理NO = BAIKA.管理NO
     WHERE
   --2024/10/28 既に選択されている管理NOを除外する処理を追加 Nomoto-S
--       SI_SB.管理NO IN (SELECT value FROM STRING_SPLIT(@in_kanri_no, ','))
       SI_SB.管理NO IN (SELECT value 
                          FROM STRING_SPLIT(@in_kanri_no, ',') AS GAMEN_KANRINO
                         WHERE NOT EXISTS(SELECT *
                                            FROM WK_見積明細情報 WK_KANRINO
                                           WHERE WK_KANRINO.WK_管理NO= @in_wk_kanri_no
				                             AND WK_KANRINO.管理NO = GAMEN_KANRINO.value
                                         )
                       )

   --2024/10/28 既に選択されている管理NOを除外する処理を追加 Nomoto-E
    
    SET @WKWK_管理NO = CONVERT(VARCHAR(36), NEWID());

    -- カーソル宣言 
    DECLARE cur CURSOR
      LOCAL FAST_FORWARD 
    FOR
      SELECT
      --仕入データの取得
        SI_SB.管理NO
      , BAIKA.貨物区分, BAIKA.契約顧客区分, SI_SB.請求先CD
      , SI_SB.成約先状況1, SI_SB.成約先状況2, SI_SB.成約先状況3, SI_SB.成約先状況4, SI_SB.成約先状況5
      , SI_SB.作業形態CD, SI_SB.契約期間開始日, SI_SB.契約期間終了日
      , BAIKA.原価項目CD, SI_SB.原価項目通貨CD, SI_SB.原価項目単位CD, SI_SB.原価項目単価
      , SI_SB.備考, SI_SB.発地CD, SI_SB.船社CD, SI_SB.ルートCD, SI_SB.着地CD
/* PPCC表示 20241114 H.Kuriyama-S */
      , SI_SB.Freight区分
/* PPCC表示 20241114 H.Kuriyama-E */
      , BAIKA.DOCFEECD, SI_SB.DOCFEE通貨CD, SI_SB.DOCFEE原価CD, SI_SB.DOCFEE単価
      , BAIKA.[DOCFEE※CD], SI_SB.[DOCFEE※通貨CD], SI_SB.[DOCFEE※原価CD], SI_SB.[DOCFEE※単価]
      , BAIKA.THCCD, SI_SB.THC通貨CD, SI_SB.THC原価CD, SI_SB.THC単価
      , BAIKA.LSSCD, SI_SB.LSS通貨CD, SI_SB.LSS原価CD, SI_SB.LSS単価
      , BAIKA.FAFCD, SI_SB.FAF通貨CD, SI_SB.FAF原価CD, SI_SB.FAF単価
      , BAIKA.YASCD, SI_SB.YAS通貨CD, SI_SB.YAS原価CD, SI_SB.YAS単価
      , BAIKA.EBSCD, SI_SB.EBS通貨CD, SI_SB.EBS原価CD, SI_SB.EBS単価
      , BAIKA.CICCD, SI_SB.CIC通貨CD, SI_SB.CIC原価CD, SI_SB.CIC単価
      , BAIKA.EMCCD, SI_SB.EMC通貨CD, SI_SB.EMC原価CD, SI_SB.EMC単価
      , BAIKA.PCSCD, SI_SB.PCS通貨CD, SI_SB.PCS原価CD, SI_SB.PCS単価
      , BAIKA.OBSCD, SI_SB.OBS通貨CD, SI_SB.OBS原価CD, SI_SB.OBS単価
      , BAIKA.PSFCD , SI_SB.PSF通貨CD, SI_SB.PSF原価CD, SI_SB.PSF単価
      , BAIKA.PSSCD, SI_SB.PSS通貨CD, SI_SB.PSS原価CD, SI_SB.PSS単価
      , BAIKA.SEALFEECD, SI_SB.SEALFEE通貨CD, SI_SB.SEALFEE原価CD, SI_SB.SEALFEE単価
      , BAIKA.CMLCD, SI_SB.CML通貨CD, SI_SB.CML原価CD, SI_SB.CML単価
      , BAIKA.AMSCD, SI_SB.AMS通貨CD, SI_SB.AMS原価CD, SI_SB.AMS単価
      , BAIKA.EFFCD, SI_SB.EFF通貨CD, SI_SB.EFF原価CD, SI_SB.EFF単価
      , BAIKA.CAFCD, SI_SB.CAF通貨CD, SI_SB.CAF原価CD, SI_SB.CAF単価
      , BAIKA.CRCCD, SI_SB.CRC通貨CD, SI_SB.CRC原価CD, SI_SB.CRC単価
      , BAIKA.T_SCD, SI_SB.T_S通貨CD, SI_SB.T_S原価CD, SI_SB.T_S単価
      , BAIKA.ADDITIONALCD, SI_SB.ADDITIONAL通貨CD, SI_SB.ADDITIONAL原価CD, SI_SB.ADDITIONAL単価
      , BAIKA.HDSCD, SI_SB.HDS通貨CD, SI_SB.HDS原価CD, SI_SB.HDS単価
      , BAIKA.[D_O交換費用※CD], SI_SB.[D_O交換費用※通貨CD], SI_SB.[D_O交換費用※原価CD], SI_SB.[D_O交換費用※単価]
      , BAIKA.[EMC※CD], SI_SB.[EMC※通貨CD], SI_SB.[EMC※原価CD], SI_SB.[EMC※単価]
      , BAIKA.FAF_YAS_EBSCD, SI_SB.FAF_YAS_EBS通貨CD, SI_SB.FAF_YAS_EBS原価CD, SI_SB.FAF_YAS_EBS単価
      , BAIKA.SPCGCD, SI_SB.SPCG通貨CD, SI_SB.SPCG原価CD, SI_SB.SPCG単価
      , BAIKA.予備4CD, SI_SB.予備4通貨CD, SI_SB.予備4原価CD, SI_SB.予備4単価
      , BAIKA.予備5CD, SI_SB.予備5通貨CD, SI_SB.予備5原価CD, SI_SB.予備5単価
      , BAIKA.予備6CD, SI_SB.予備6通貨CD, SI_SB.予備6原価CD, SI_SB.予備6単価
      , BAIKA.予備7CD, SI_SB.予備7通貨CD, SI_SB.予備7原価CD, SI_SB.予備7単価
      , BAIKA.予備8CD, SI_SB.予備8通貨CD, SI_SB.予備8原価CD, SI_SB.予備8単価
      , BAIKA.予備9CD, SI_SB.予備9通貨CD, SI_SB.予備9原価CD, SI_SB.予備9単価
      , BAIKA.予備10CD, SI_SB.予備10通貨CD, SI_SB.予備10原価CD, SI_SB.予備10単価
      , BAIKA.予備11CD, SI_SB.予備11通貨CD, SI_SB.予備11原価CD, SI_SB.予備11単価
      , SI_SB.FreeTime, SI_SB.FreeTime備考, SI_SB.外貨合計, SI_SB.円合計
      -- 売価データの取得
	  , BAIKA.DOCFEECD, BAIKA.DOCFEE通貨CD, BAIKA.DOCFEE原価CD, BAIKA.DOCFEE単価
      , BAIKA.[DOCFEE※CD], BAIKA.[DOCFEE※通貨CD], BAIKA.[DOCFEE※原価CD], BAIKA.[DOCFEE※単価]
      , BAIKA.THCCD, BAIKA.THC通貨CD, BAIKA.THC原価CD, BAIKA.THC単価
      , BAIKA.LSSCD, BAIKA.LSS通貨CD, BAIKA.LSS原価CD, BAIKA.LSS単価
      , BAIKA.FAFCD, BAIKA.FAF通貨CD, BAIKA.FAF原価CD, BAIKA.FAF単価
      , BAIKA.YASCD, BAIKA.YAS通貨CD, BAIKA.YAS原価CD, BAIKA.YAS単価
      , BAIKA.EBSCD, BAIKA.EBS通貨CD, BAIKA.EBS原価CD, BAIKA.EBS単価
      , BAIKA.CICCD, BAIKA.CIC通貨CD, BAIKA.CIC原価CD, BAIKA.CIC単価
      , BAIKA.EMCCD, BAIKA.EMC通貨CD, BAIKA.EMC原価CD, BAIKA.EMC単価
      , BAIKA.PCSCD, BAIKA.PCS通貨CD, BAIKA.PCS原価CD, BAIKA.PCS単価
      , BAIKA.OBSCD, BAIKA.OBS通貨CD, BAIKA.OBS原価CD, BAIKA.OBS単価
      , BAIKA.PSFCD , BAIKA.PSF通貨CD, BAIKA.PSF原価CD, BAIKA.PSF単価
      , BAIKA.PSSCD, BAIKA.PSS通貨CD, BAIKA.PSS原価CD, BAIKA.PSS単価
      , BAIKA.SEALFEECD, BAIKA.SEALFEE通貨CD, BAIKA.SEALFEE原価CD, BAIKA.SEALFEE単価
      , BAIKA.CMLCD, BAIKA.CML通貨CD, BAIKA.CML原価CD, BAIKA.CML単価
      , BAIKA.AMSCD, BAIKA.AMS通貨CD, BAIKA.AMS原価CD, BAIKA.AMS単価
      , BAIKA.EFFCD, BAIKA.EFF通貨CD, BAIKA.EFF原価CD, BAIKA.EFF単価
      , BAIKA.CAFCD, BAIKA.CAF通貨CD, BAIKA.CAF原価CD, BAIKA.CAF単価
      , BAIKA.CRCCD, BAIKA.CRC通貨CD, BAIKA.CRC原価CD, BAIKA.CRC単価
      , BAIKA.T_SCD, BAIKA.T_S通貨CD, BAIKA.T_S原価CD, BAIKA.T_S単価
      , BAIKA.ADDITIONALCD, BAIKA.ADDITIONAL通貨CD, BAIKA.ADDITIONAL原価CD, BAIKA.ADDITIONAL単価
      , BAIKA.HDSCD, BAIKA.HDS通貨CD, BAIKA.HDS原価CD, BAIKA.HDS単価
      , BAIKA.[D_O交換費用※CD], BAIKA.[D_O交換費用※通貨CD], BAIKA.[D_O交換費用※原価CD], BAIKA.[D_O交換費用※単価]
      , BAIKA.[EMC※CD], BAIKA.[EMC※通貨CD], BAIKA.[EMC※原価CD],BAIKA.[EMC※単価]
      , BAIKA.FAF_YAS_EBSCD, BAIKA.FAF_YAS_EBS通貨CD, BAIKA.FAF_YAS_EBS原価CD,BAIKA.FAF_YAS_EBS単価
      , BAIKA.SPCGCD, BAIKA.SPCG通貨CD, BAIKA.SPCG原価CD,BAIKA.SPCG単価
      , BAIKA.予備4CD, BAIKA.予備4通貨CD, BAIKA.予備4原価CD,BAIKA.予備4単価
      , BAIKA.予備5CD, BAIKA.予備5通貨CD, BAIKA.予備5原価CD,BAIKA.予備5単価
      , BAIKA.予備6CD, BAIKA.予備6通貨CD, BAIKA.予備6原価CD,BAIKA.予備6単価
      , BAIKA.予備7CD, BAIKA.予備7通貨CD, BAIKA.予備7原価CD,BAIKA.予備7単価
      , BAIKA.予備8CD, BAIKA.予備8通貨CD, BAIKA.予備8原価CD,BAIKA.予備8単価
      , BAIKA.予備9CD, BAIKA.予備9通貨CD, BAIKA.予備9原価CD,BAIKA.予備9単価
      , BAIKA.予備10CD, BAIKA.予備10通貨CD, BAIKA.予備10原価CD, BAIKA.予備10単価
      , BAIKA.予備11CD, BAIKA.予備11通貨CD, BAIKA.予備11原価CD, BAIKA.予備11単価
	  , BAIKA.BASEFREIGHT通貨CD, BAIKA.BASEFREIGHT単価, BAIKA.GRI通貨CD, BAIKA.GRI単価, BAIKA.TTS通貨CD, BAIKA.TTS単価
      , BAIKA.合計概算, BAIKA.粗利, BAIKA.粗利率
	  FROM
        T_仕入SB連携情報 SI_SB
        INNER JOIN T_売価情報 BAIKA
        ON SI_SB.管理NO = BAIKA.管理NO
      WHERE

   --2024/10/28 既に選択されている管理NOを除外する処理を追加 Nomoto-S
--        SI_SB.管理NO IN (SELECT value FROM STRING_SPLIT(@in_kanri_no, ','))
       SI_SB.管理NO IN (SELECT value 
                          FROM STRING_SPLIT(@in_kanri_no, ',') AS GAMEN_KANRINO
                         WHERE NOT EXISTS(SELECT *
                                            FROM WK_見積明細情報 WK_KANRINO
                                           WHERE WK_KANRINO.WK_管理NO= @in_wk_kanri_no
				                             AND WK_KANRINO.管理NO = GAMEN_KANRINO.value
                                         )
                       )

   --2024/10/28 既に選択されている管理NOを除外する処理を追加 Nomoto-E


      ORDER BY
        SI_SB.契約期間開始日, SI_SB.契約期間終了日,SI_SB.発地CD, SI_SB.着地CD, SI_SB.船社CD, SI_SB.ルートCD;

    -- カーソルオープン
    OPEN cur;
    -- 先頭レコード読み込み
    FETCH NEXT FROM cur
      INTO
          @管理NO
        , @貨物区分, @契約顧客区分, @請求先CD
        , @成約先状況1, @成約先状況2, @成約先状況3, @成約先状況4, @成約先状況5
        , @作業形態CD, @契約期間開始日, @契約期間終了日
        , @原価項目CD, @原価項目通貨CD, @原価項目単位CD, @原価項目単価
        , @備考, @発地CD, @船社CD, @ルートCD, @着地CD
/* PPCC表示 20241114 H.Kuriyama-S */
        , @Freight区分
/* PPCC表示 20241114 H.Kuriyama-E */
        , @DOCFEECD, @DOCFEE通貨CD, @DOCFEE原価CD, @DOCFEE単価
        , @DOCFEE2CD, @DOCFEE2通貨CD, @DOCFEE2原価CD, @DOCFEE2単価
        , @THCCD, @THC通貨CD, @THC原価CD, @THC単価
        , @LSSCD, @LSS通貨CD, @LSS原価CD, @LSS単価
        , @FAFCD, @FAF通貨CD, @FAF原価CD, @FAF単価
        , @YASCD, @YAS通貨CD, @YAS原価CD, @YAS単価
        , @EBSCD, @EBS通貨CD, @EBS原価CD, @EBS単価
        , @CICCD, @CIC通貨CD, @CIC原価CD, @CIC単価
        , @EMCCD, @EMC通貨CD, @EMC原価CD, @EMC単価
        , @PCSCD, @PCS通貨CD, @PCS原価CD, @PCS単価
        , @OBSCD, @OBS通貨CD, @OBS原価CD, @OBS単価
        , @PSFCD ,@PSF通貨CD, @PSF原価CD, @PSF単価
        , @PSSCD, @PSS通貨CD, @PSS原価CD, @PSS単価
        , @SEALFEECD, @SEALFEE通貨CD, @SEALFEE原価CD, @SEALFEE単価
        , @CMLCD, @CML通貨CD, @CML原価CD, @CML単価
        , @AMSCD, @AMS通貨CD, @AMS原価CD, @AMS単価
        , @EFFCD, @EFF通貨CD, @EFF原価CD, @EFF単価
        , @CAFCD, @CAF通貨CD, @CAF原価CD, @CAF単価
        , @CRCCD, @CRC通貨CD, @CRC原価CD, @CRC単価
        , @T_SCD, @T_S通貨CD, @T_S原価CD, @T_S単価
        , @ADDITIONALCD, @ADDITIONAL通貨CD, @ADDITIONAL原価CD, @ADDITIONAL単価
        , @HDSCD, @HDS通貨CD, @HDS原価CD, @HDS単価
        , @D_O交換費用2CD, @D_O交換費用2通貨CD, @D_O交換費用2原価CD, @D_O交換費用2単価
        , @EMC2CD, @EMC2通貨CD, @EMC2原価CD, @EMC2単価
        , @FAF_YAS_EBSCD, @FAF_YAS_EBS通貨CD, @FAF_YAS_EBS原価CD, @FAF_YAS_EBS単価
        , @SPCGCD, @SPCG通貨CD, @SPCG原価CD, @SPCG単価
        , @予備4CD, @予備4通貨CD, @予備4原価CD, @予備4単価
        , @予備5CD, @予備5通貨CD, @予備5原価CD, @予備5単価
        , @予備6CD, @予備6通貨CD, @予備6原価CD, @予備6単価
        , @予備7CD, @予備7通貨CD, @予備7原価CD, @予備7単価
        , @予備8CD, @予備8通貨CD, @予備8原価CD, @予備8単価
        , @予備9CD, @予備9通貨CD, @予備9原価CD, @予備9単価
        , @予備10CD, @予備10通貨CD, @予備10原価CD, @予備10単価
        , @予備11CD, @予備11通貨CD, @予備11原価CD, @予備11単価
        , @FreeTime, @FreeTime備考, @外貨合計, @円合計
		-- 売価情報
		, @売価_DOCFEECD, @売価_DOCFEE通貨CD, @売価_DOCFEE原価CD, @売価_DOCFEE単価
        , @売価_DOCFEE2CD, @売価_DOCFEE2通貨CD, @売価_DOCFEE2原価CD, @売価_DOCFEE2単価
        , @売価_THCCD, @売価_THC通貨CD, @売価_THC原価CD, @売価_THC単価
        , @売価_LSSCD, @売価_LSS通貨CD, @売価_LSS原価CD, @売価_LSS単価
        , @売価_FAFCD, @売価_FAF通貨CD, @売価_FAF原価CD, @売価_FAF単価
        , @売価_YASCD, @売価_YAS通貨CD, @売価_YAS原価CD, @売価_YAS単価
        , @売価_EBSCD, @売価_EBS通貨CD, @売価_EBS原価CD, @売価_EBS単価
        , @売価_CICCD, @売価_CIC通貨CD, @売価_CIC原価CD, @売価_CIC単価
        , @売価_EMCCD, @売価_EMC通貨CD, @売価_EMC原価CD, @売価_EMC単価
        , @売価_PCSCD, @売価_PCS通貨CD, @売価_PCS原価CD, @売価_PCS単価
        , @売価_OBSCD, @売価_OBS通貨CD, @売価_OBS原価CD, @売価_OBS単価
        , @売価_PSFCD, @売価_PSF通貨CD, @売価_PSF原価CD, @売価_PSF単価
        , @売価_PSSCD, @売価_PSS通貨CD, @売価_PSS原価CD, @売価_PSS単価
        , @売価_SEALFEECD, @売価_SEALFEE通貨CD, @売価_SEALFEE原価CD, @売価_SEALFEE単価
        , @売価_CMLCD, @売価_CML通貨CD, @売価_CML原価CD, @売価_CML単価
        , @売価_AMSCD, @売価_AMS通貨CD, @売価_AMS原価CD, @売価_AMS単価
        , @売価_EFFCD, @売価_EFF通貨CD, @売価_EFF原価CD, @売価_EFF単価
        , @売価_CAFCD, @売価_CAF通貨CD, @売価_CAF原価CD, @売価_CAF単価
        , @売価_CRCCD, @売価_CRC通貨CD, @売価_CRC原価CD, @売価_CRC単価
        , @売価_T_SCD, @売価_T_S通貨CD, @売価_T_S原価CD, @売価_T_S単価
        , @売価_ADDITIONALCD, @売価_ADDITIONAL通貨CD, @売価_ADDITIONAL原価CD, @売価_ADDITIONAL単価
        , @売価_HDSCD, @売価_HDS通貨CD, @売価_HDS原価CD, @売価_HDS単価
        , @売価_D_O交換費用2CD, @売価_D_O交換費用2通貨CD, @売価_D_O交換費用2原価CD, @売価_D_O交換費用2単価
        , @売価_EMC2CD, @売価_EMC2通貨CD, @売価_EMC2原価CD, @売価_EMC2単価
        , @売価_FAF_YAS_EBSCD, @売価_FAF_YAS_EBS通貨CD, @売価_FAF_YAS_EBS原価CD, @売価_FAF_YAS_EBS単価
        , @売価_SPCGCD, @売価_SPCG通貨CD, @売価_SPCG原価CD, @売価_SPCG単価
        , @売価_予備4CD, @売価_予備4通貨CD, @売価_予備4原価CD, @売価_予備4単価
        , @売価_予備5CD, @売価_予備5通貨CD, @売価_予備5原価CD, @売価_予備5単価
        , @売価_予備6CD, @売価_予備6通貨CD, @売価_予備6原価CD, @売価_予備6単価
        , @売価_予備7CD, @売価_予備7通貨CD, @売価_予備7原価CD, @売価_予備7単価
        , @売価_予備8CD, @売価_予備8通貨CD, @売価_予備8原価CD, @売価_予備8単価
        , @売価_予備9CD, @売価_予備9通貨CD, @売価_予備9原価CD, @売価_予備9単価
        , @売価_予備10CD, @売価_予備10通貨CD, @売価_予備10原価CD, @売価_予備10単価
        , @売価_予備11CD, @売価_予備11通貨CD, @売価_予備11原価CD, @売価_予備11単価
        , @売価_BASEFREIGHT通貨CD, @売価_BASEFREIGHT単価, @売価_GRI通貨CD, @売価_GRI単価,@売価_TTS通貨CD, @売価_TTS単価
		, @売価_合計概算, @売価_粗利,@売価_粗利率;

    WHILE @@FETCH_STATUS = 0
    BEGIN
      
	  -- 仕入の合計
	  SET @合計概算 = (@外貨合計 * ISNULL(@売価_TTS単価,0)) + @円合計
	  
      -- 初期化
      SET @no = 0;
	  SET @処理区分 = 1;

      DELETE FROM #TEMP_WK_MITUMORI_DETAIL_CREATE_SIIRE;
      DELETE FROM #TEMP_WK_MITUMORI_DETAIL_CREATE_BAIKA;
      
	  --売価更新処理を追加 2025/11/27 Totec-S　※比較元変更（売価⇒仕入）
      SET @売価_DOCFEE単価_前回         = @DOCFEE単価;
      SET @売価_DOCFEE2単価_前回        = @DOCFEE2単価;
      SET @売価_THC単価_前回            = @THC単価;
      SET @売価_LSS単価_前回            = @LSS単価;
      SET @売価_FAF単価_前回            = @FAF単価;
      SET @売価_YAS単価_前回            = @YAS単価;
      SET @売価_EBS単価_前回            = @EBS単価;
      SET @売価_CIC単価_前回            = @CIC単価;
      SET @売価_EMC単価_前回            = @EMC単価;
      SET @売価_PCS単価_前回            = @PCS単価;
      SET @売価_OBS単価_前回            = @OBS単価;
      SET @売価_PSF単価_前回            = @PSF単価;
      SET @売価_PSS単価_前回            = @PSS単価;
      SET @売価_SEALFEE単価_前回        = @SEALFEE単価;
      SET @売価_CML単価_前回            = @CML単価;
      SET @売価_AMS単価_前回            = @AMS単価;
      SET @売価_EFF単価_前回            = @EFF単価;
      SET @売価_CAF単価_前回            = @CAF単価;
      SET @売価_CRC単価_前回            = @CRC単価;
      SET @売価_T_S単価_前回            = @T_S単価;
      SET @売価_ADDITIONAL単価_前回     = @ADDITIONAL単価;
      SET @売価_HDS単価_前回            = @HDS単価;
      SET @売価_D_O交換費用2単価_前回   = @D_O交換費用2単価;
      SET @売価_EMC2単価_前回           = @EMC2単価;
      SET @売価_FAF_YAS_EBS単価_前回    = @FAF_YAS_EBS単価;
      SET @売価_SPCG単価_前回           = @SPCG単価;
      SET @売価_予備4単価_前回          = @予備4単価;
      SET @売価_予備5単価_前回          = @予備5単価;
      SET @売価_予備6単価_前回          = @予備6単価;
      SET @売価_予備7単価_前回          = @予備7単価;
      SET @売価_予備8単価_前回          = @予備8単価;
      SET @売価_予備9単価_前回          = @予備9単価;
      SET @売価_予備10単価_前回         = @予備10単価;
      SET @売価_予備11単価_前回         = @予備11単価;
      SET @売価_BASEFREIGHT単価_前回    = 0;
      SET @売価_GRI単価_前回            = @原価項目単価;
      SET @売価_TTS単価_前回            = 0;

      SELECT TOP (1) 
	         @売価_DOCFEE単価_前回 = TB.DOCFEE単価
	       , @売価_DOCFEE2単価_前回 = TB.[DOCFEE※単価]
	       , @売価_THC単価_前回 = TB.THC単価
	       , @売価_LSS単価_前回 = TB.LSS単価
	       , @売価_FAF単価_前回 = TB.FAF単価
	       , @売価_YAS単価_前回 = TB.YAS単価
	       , @売価_EBS単価_前回 = TB.EBS単価
	       , @売価_CIC単価_前回 = TB.CIC単価
	       , @売価_EMC単価_前回 = TB.EMC単価
	       , @売価_PCS単価_前回 = TB.PCS単価
	       , @売価_OBS単価_前回 = TB.OBS単価
	       , @売価_PSF単価_前回 = TB.PSF単価
	       , @売価_PSS単価_前回 = TB.PSS単価
	       , @売価_SEALFEE単価_前回 = TB.SEALFEE単価
	       , @売価_CML単価_前回 = TB.CML単価
	       , @売価_AMS単価_前回 = TB.AMS単価
	       , @売価_EFF単価_前回 = TB.EFF単価
	       , @売価_CAF単価_前回 = TB.CAF単価
	       , @売価_CRC単価_前回 = TB.CRC単価
	       , @売価_T_S単価_前回 = TB.T_S単価
	       , @売価_ADDITIONAL単価_前回 = TB.ADDITIONAL単価
	       , @売価_HDS単価_前回 = TB.HDS単価
	       , @売価_D_O交換費用2単価_前回 = TB.[D_O交換費用※単価]
	       , @売価_EMC2単価_前回 = TB.[EMC※単価]
	       , @売価_FAF_YAS_EBS単価_前回 = TB.FAF_YAS_EBS単価
	       , @売価_SPCG単価_前回 = TB.SPCG単価
	       , @売価_予備4単価_前回 = TB.予備4単価
	       , @売価_予備5単価_前回 = TB.予備5単価
	       , @売価_予備6単価_前回 = TB.予備6単価
	       , @売価_予備7単価_前回 = TB.予備7単価
	       , @売価_予備8単価_前回 = TB.予備8単価
	       , @売価_予備9単価_前回 = TB.予備9単価
	       , @売価_予備10単価_前回 = TB.予備10単価
	       , @売価_予備11単価_前回 = TB.予備11単価
	       , @売価_BASEFREIGHT単価_前回 = 0
	       , @売価_GRI単価_前回 = TB.原価項目単価
		   , @売価_TTS単価_前回 = 0
	    FROM T_仕入SB連携情報 TB
       WHERE TB.ルートCD       = @ルートCD
		 AND TB.船社CD         = @船社CD
		 AND TB.発地CD         = @発地CD
		 AND TB.着地CD         = @着地CD
	     AND TB.原価項目単位CD = @原価項目単位CD
		 AND TB.作業形態CD     = @作業形態CD
		 AND TB.請求先CD       = @請求先CD
		 AND TB.契約期間終了日 < @契約期間終了日
		 AND ((TB.請求先CD = 'FAK00001' AND (TB.成約先状況5 IS NULL OR TB.成約先状況5 = '')) OR TB.請求先CD <> 'FAK00001')
		 AND TB.Freight区分 = @Freight区分
		ORDER BY TB.契約期間終了日 DESC;
	 -- --売価更新処理を追加 2025/11/27 Totec-E　※比較元変更（売価⇒仕入）

      -- 一時テーブルに単価がNULLでない情報を追加していく
      IF @DOCFEEFLG = 1 
      BEGIN
        SET @no += 1;
        INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_SIIRE
        VALUES
        (@no, @DOCFEECD, @DOCFEE通貨CD, @DOCFEE原価CD, @DOCFEE単価);

		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_BAIKA
        VALUES
		--売価更新処理を追加 2025/11/27
        (@no, @売価_DOCFEECD, @売価_DOCFEE通貨CD, @売価_DOCFEE原価CD, @売価_DOCFEE単価, @売価_DOCFEE単価_前回);

      END;
      IF @DOCFEE2FLG = 1 
      BEGIN
        SET @no += 1;
        INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_SIIRE
        VALUES
        (@no, @DOCFEE2CD, @DOCFEE2通貨CD, @DOCFEE2原価CD, @DOCFEE2単価);

		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_BAIKA
        VALUES
		--売価更新処理を追加 2025/11/27
        (@no, @売価_DOCFEE2CD, @売価_DOCFEE2通貨CD, @売価_DOCFEE2原価CD, @売価_DOCFEE2単価, @売価_DOCFEE2単価_前回);
      END;
      IF @THCFLG = 1 
      BEGIN
        SET @no += 1;
        INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_SIIRE
        VALUES
        (@no, @THCCD, @THC通貨CD, @THC原価CD, @THC単価);

		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_BAIKA
        VALUES
		--売価更新処理を追加 2025/11/27
        (@no, @売価_THCCD, @売価_THC通貨CD, @売価_THC原価CD, @売価_THC単価, @売価_THC単価_前回);
      END;
      IF @LSSFLG = 1 
      BEGIN
        SET @no += 1;
        INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_SIIRE
        VALUES
        (@no, @LSSCD, @LSS通貨CD, @LSS原価CD, @LSS単価);

		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_BAIKA
        VALUES
		--売価更新処理を追加 2025/11/27
        (@no, @売価_LSSCD, @売価_LSS通貨CD, @売価_LSS原価CD, @売価_LSS単価, @売価_LSS単価_前回);
      END;
      IF @FAFFLG = 1 
      BEGIN
        SET @no += 1;
        INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_SIIRE
        VALUES
        (@no, @FAFCD, @FAF通貨CD, @FAF原価CD, @FAF単価);

		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_BAIKA
        VALUES
		--売価更新処理を追加 2025/11/27
        (@no, @売価_FAFCD, @売価_FAF通貨CD, @売価_FAF原価CD, @売価_FAF単価, @売価_FAF単価_前回);
      END;
      IF @YASFLG = 1 
      BEGIN
        SET @no += 1;
        INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_SIIRE
        VALUES
        (@no, @YASCD, @YAS通貨CD, @YAS原価CD, @YAS単価);

		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_BAIKA
        VALUES
		--売価更新処理を追加 2025/11/27
        (@no, @売価_YASCD, @売価_YAS通貨CD, @売価_YAS原価CD, @売価_YAS単価, @売価_YAS単価_前回);
      END;
      IF @EBSFLG = 1 
      BEGIN
        SET @no += 1;
        INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_SIIRE
        VALUES
        (@no, @EBSCD, @EBS通貨CD, @EBS原価CD, @EBS単価);

		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_BAIKA
        VALUES
		--売価更新処理を追加 2025/11/27
        (@no, @売価_EBSCD, @売価_EBS通貨CD, @売価_EBS原価CD, @売価_EBS単価, @売価_EBS単価_前回);
      END;
      IF @CICFLG = 1 
      BEGIN
        SET @no += 1;
        INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_SIIRE
        VALUES
        (@no, @CICCD, @CIC通貨CD, @CIC原価CD, @CIC単価);

		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_BAIKA
        VALUES
		--売価更新処理を追加 2025/11/27
        (@no, @売価_CICCD, @売価_CIC通貨CD, @売価_CIC原価CD, @売価_CIC単価, @売価_CIC単価_前回);
      END;
      IF @EMCFLG = 1 
      BEGIN
        SET @no += 1;
        INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_SIIRE
        VALUES
        (@no, @EMCCD, @EMC通貨CD, @EMC原価CD, @EMC単価);

		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_BAIKA
        VALUES
		--売価更新処理を追加 2025/11/27
        (@no, @売価_EMCCD, @売価_EMC通貨CD, @売価_EMC原価CD, @売価_EMC単価, @売価_EMC単価_前回);
      END;
      IF @PCSFLG = 1
      BEGIN
        SET @no += 1;
        INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_SIIRE
        VALUES
        (@no, @PCSCD, @PCS通貨CD, @PCS原価CD, @PCS単価);

		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_BAIKA
        VALUES
		--売価更新処理を追加 2025/11/27
        (@no, @売価_PCSCD, @売価_PCS通貨CD, @売価_PCS原価CD, @売価_PCS単価, @売価_PCS単価_前回);
      END;
      IF @OBSFLG = 1
      BEGIN
        SET @no += 1;
        INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_SIIRE
        VALUES
        (@no, @OBSCD, @OBS通貨CD, @OBS原価CD, @OBS単価);

		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_BAIKA
        VALUES
		--売価更新処理を追加 2025/11/27
        (@no, @売価_OBSCD, @売価_OBS通貨CD, @売価_OBS原価CD, @売価_OBS単価, @売価_OBS単価_前回);
      END;
      IF @PSFFLG = 1
      BEGIN
        SET @no += 1;
        INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_SIIRE
        VALUES
        (@no, @PSFCD , @PSF通貨CD, @PSF原価CD, @PSF単価);

		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_BAIKA
        VALUES
		--売価更新処理を追加 2025/11/27
        (@no, @売価_PSFCD , @売価_PSF通貨CD, @売価_PSF原価CD, @売価_PSF単価, @売価_PSF単価_前回);
      END;
      IF @PSSFLG = 1
      BEGIN
        SET @no += 1;
        INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_SIIRE
        VALUES
        (@no, @PSSCD, @PSS通貨CD, @PSS原価CD, @PSS単価);

		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_BAIKA
        VALUES
		--売価更新処理を追加 2025/11/27
        (@no, @売価_PSSCD, @売価_PSS通貨CD, @売価_PSS原価CD, @売価_PSS単価, @売価_PSS単価_前回);
      END;
      IF @SEALFEEFLG = 1
      BEGIN
        SET @no += 1;
        INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_SIIRE
        VALUES
        (@no, @SEALFEECD, @SEALFEE通貨CD, @SEALFEE原価CD, @SEALFEE単価);

		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_BAIKA
        VALUES
		--売価更新処理を追加 2025/11/27
        (@no, @売価_SEALFEECD, @売価_SEALFEE通貨CD, @売価_SEALFEE原価CD, @売価_SEALFEE単価, @売価_SEALFEE単価_前回);
      END;
      IF @CMLFLG = 1
      BEGIN
        SET @no += 1;
        INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_SIIRE
        VALUES
        (@no, @CMLCD, @CML通貨CD, @CML原価CD, @CML単価);

		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_BAIKA
        VALUES
		--売価更新処理を追加 2025/11/27
        (@no, @売価_CMLCD, @売価_CML通貨CD, @売価_CML原価CD, @売価_CML単価, @売価_CML単価_前回);
      END;
      IF @AMSFLG = 1
      BEGIN
        SET @no += 1;
        INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_SIIRE
        VALUES
        (@no, @AMSCD, @AMS通貨CD, @AMS原価CD, @AMS単価);

		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_BAIKA
        VALUES
		--売価更新処理を追加 2025/11/27
        (@no, @売価_AMSCD, @売価_AMS通貨CD, @売価_AMS原価CD, @売価_AMS単価, @売価_AMS単価_前回);
      END;
      IF @EFFFLG = 1
      BEGIN
        SET @no += 1;
        INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_SIIRE
        VALUES
        (@no, @EFFCD, @EFF通貨CD, @EFF原価CD, @EFF単価);

		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_BAIKA
        VALUES
		--売価更新処理を追加 2025/11/27
        (@no, @売価_EFFCD, @売価_EFF通貨CD, @売価_EFF原価CD, @売価_EFF単価, @売価_EFF単価_前回);
      END;
      IF @CAFFLG = 1
      BEGIN
        SET @no += 1;
        INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_SIIRE
        VALUES
        (@no, @CAFCD, @CAF通貨CD, @CAF原価CD, @CAF単価);

		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_BAIKA
        VALUES
		--売価更新処理を追加 2025/11/27
        (@no, @売価_CAFCD, @売価_CAF通貨CD, @売価_CAF原価CD, @売価_CAF単価, @売価_CAF単価_前回);
      END;
      IF @CRCFLG = 1
      BEGIN
        SET @no += 1;
        INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_SIIRE
        VALUES
        (@no, @CRCCD, @CRC通貨CD, @CRC原価CD, @CRC単価);

        INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_BAIKA
        VALUES
		--売価更新処理を追加 2025/11/27
        (@no, @売価_CRCCD, @売価_CRC通貨CD, @売価_CRC原価CD, @売価_CRC単価, @売価_CRC単価_前回);
      END;
      IF @T_SFLG = 1
      BEGIN
        SET @no += 1;
        INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_SIIRE
        VALUES
        (@no, @T_SCD, @T_S通貨CD, @T_S原価CD, @T_S単価);

		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_BAIKA
        VALUES
		--売価更新処理を追加 2025/11/27
        (@no, @売価_T_SCD, @売価_T_S通貨CD, @売価_T_S原価CD, @売価_T_S単価, @売価_T_S単価_前回);
      END;
      IF @ADDITIONALFLG = 1
      BEGIN
        SET @no += 1;
        INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_SIIRE
        VALUES
        (@no, @ADDITIONALCD, @ADDITIONAL通貨CD, @ADDITIONAL原価CD, @ADDITIONAL単価);

		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_BAIKA
        VALUES
		--売価更新処理を追加 2025/11/27
        (@no, @売価_ADDITIONALCD, @売価_ADDITIONAL通貨CD, @売価_ADDITIONAL原価CD, @売価_ADDITIONAL単価, @売価_ADDITIONAL単価_前回);
      END;
      IF @HDSFLG = 1
      BEGIN
        SET @no += 1;
        INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_SIIRE
        VALUES
        (@no, @HDSCD, @HDS通貨CD, @HDS原価CD, @HDS単価);

		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_BAIKA
        VALUES
		--売価更新処理を追加 2025/11/27
        (@no, @売価_HDSCD, @売価_HDS通貨CD, @売価_HDS原価CD, @売価_HDS単価, @売価_HDS単価_前回);
      END;
      IF @D_O交換費用FLG = 1
      BEGIN
        SET @no += 1;
        INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_SIIRE
        VALUES
        (@no, @D_O交換費用2CD, @D_O交換費用2通貨CD, @D_O交換費用2原価CD, @D_O交換費用2単価);

		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_BAIKA
        VALUES
		--売価更新処理を追加 2025/11/27
        (@no, @売価_D_O交換費用2CD, @売価_D_O交換費用2通貨CD, @売価_D_O交換費用2原価CD, @売価_D_O交換費用2単価, @売価_D_O交換費用2単価_前回);
      END;
      IF @EMC2FLG = 1
      BEGIN
        SET @no += 1;
        INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_SIIRE
        VALUES
        (@no, @EMC2CD, @EMC2通貨CD, @EMC2原価CD, @EMC2単価);

		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_BAIKA
        VALUES
		--売価更新処理を追加 2025/11/27
        (@no, @売価_EMC2CD, @売価_EMC2通貨CD, @売価_EMC2原価CD, @売価_EMC2単価, @売価_EMC2単価_前回);
      END;
      IF @FAF_YAS_EBSFLG = 1
      BEGIN
        SET @no += 1;
        INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_SIIRE
        VALUES
        (@no, @FAF_YAS_EBSCD, @FAF_YAS_EBS通貨CD, @FAF_YAS_EBS原価CD, @FAF_YAS_EBS単価);

		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_BAIKA
        VALUES
		--売価更新処理を追加 2025/11/27
        (@no, @売価_FAF_YAS_EBSCD, @売価_FAF_YAS_EBS通貨CD, @売価_FAF_YAS_EBS原価CD, @売価_FAF_YAS_EBS単価, @売価_FAF_YAS_EBS単価_前回);
      END;
      IF @SPCGFLG = 1
      BEGIN
        SET @no += 1;
        INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_SIIRE
        VALUES
        (@no, @SPCGCD, @SPCG通貨CD, @SPCG原価CD, @SPCG単価);

		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_BAIKA
        VALUES
		--売価更新処理を追加 2025/11/27
        (@no, @売価_SPCGCD, @売価_SPCG通貨CD, @売価_SPCG原価CD, @売価_SPCG単価, @売価_SPCG単価_前回);
      END;
      IF @予備4FLG = 1
      BEGIN
        SET @no += 1;
        INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_SIIRE
        VALUES
        (@no, @予備4CD, @予備4通貨CD, @予備4原価CD, @予備4単価);

		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_BAIKA
        VALUES
		--売価更新処理を追加 2025/11/27
        (@no, @売価_予備4CD, @売価_予備4通貨CD, @売価_予備4原価CD, @売価_予備4単価, @売価_予備4単価_前回);
      END;
      IF @予備5FLG = 1
      BEGIN
        SET @no += 1;
        INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_SIIRE
        VALUES
        (@no, @予備5CD, @予備5通貨CD, @予備5原価CD, @予備5単価);

		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_BAIKA
        VALUES
		--売価更新処理を追加 2025/11/27
        (@no, @売価_予備5CD, @売価_予備5通貨CD, @売価_予備5原価CD, @売価_予備5単価, @売価_予備5単価_前回);
      END;
      IF @予備6FLG = 1
      BEGIN
        SET @no += 1;
        INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_SIIRE
        VALUES
        (@no, @予備6CD, @予備6通貨CD, @予備6原価CD, @予備6単価);

		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_BAIKA
        VALUES
		--売価更新処理を追加 2025/11/27
        (@no, @売価_予備6CD, @売価_予備6通貨CD, @売価_予備6原価CD, @売価_予備6単価, @売価_予備6単価_前回);
      END;
      IF @予備7FLG = 1
      BEGIN
        SET @no += 1;
        INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_SIIRE
        VALUES
        (@no, @予備7CD, @予備7通貨CD, @予備7原価CD, @予備7単価);

		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_BAIKA
        VALUES
		--売価更新処理を追加 2025/11/27
        (@no, @売価_予備7CD, @売価_予備7通貨CD, @売価_予備7原価CD, @売価_予備7単価, @売価_予備7単価_前回);
      END;
      IF @予備8FLG = 1
      BEGIN
        SET @no += 1;
        INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_SIIRE
        VALUES
        (@no, @予備8CD, @予備8通貨CD, @予備8原価CD, @予備8単価);

		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_BAIKA
        VALUES
		--売価更新処理を追加 2025/11/27
        (@no, @売価_予備8CD, @売価_予備8通貨CD, @売価_予備8原価CD, @売価_予備8単価, @売価_予備8単価_前回);
      END;
      IF @予備9FLG = 1
      BEGIN
        SET @no += 1;
        INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_SIIRE
        VALUES
        (@no, @予備9CD, @予備9通貨CD, @予備9原価CD, @予備9単価);

		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_BAIKA
        VALUES
		--売価更新処理を追加 2025/11/27
        (@no, @売価_予備9CD, @売価_予備9通貨CD, @売価_予備9原価CD, @売価_予備9単価, @売価_予備9単価_前回);
      END;
      IF @予備10FLG = 1
      BEGIN
        SET @no += 1;
        INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_SIIRE
        VALUES
        (@no, @予備10CD, @予備10通貨CD, @予備10原価CD, @予備10単価);

		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_BAIKA
        VALUES
		--売価更新処理を追加 2025/11/27
        (@no, @売価_予備10CD, @売価_予備10通貨CD, @売価_予備10原価CD, @売価_予備10単価, @売価_予備10単価_前回);
      END;
      IF @予備11FLG = 1
      BEGIN
        SET @no += 1;
        INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_SIIRE
        VALUES
        (@no, @予備11CD, @予備11通貨CD, @予備11原価CD, @予備11単価);

		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_BAIKA
        VALUES
		--売価更新処理を追加 2025/11/27
        (@no, @売価_予備11CD, @売価_予備11通貨CD, @売価_予備11原価CD, @売価_予備11単価, @売価_予備11単価_前回);
      END;
      WHILE @no < 20
      BEGIN
        SET @no += 1;
        INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_SIIRE
        VALUES
        (@no, NULL, NULL, NULL, NULL);

		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_BAIKA
        VALUES
		--売価更新処理を追加 2025/11/27
        (@no, NULL, NULL, NULL, NULL, NULL);
      END;
	  
      -- 仕入の登録処理
      INSERT INTO WKWK_見積明細情報
      SELECT
          @WKWK_管理NO ,@in_wk_kanri_no,@in_tanto,'仕入', @管理NO, @in_tanto, NULL, NULL, '0000', NULL
        , @貨物区分, @契約顧客区分, @請求先CD
        , @成約先状況1, @成約先状況2, @成約先状況3, @成約先状況4, @成約先状況5, NULL
        , @作業形態CD, NULL, @契約期間開始日, @契約期間終了日
        , @発地CD, @船社CD, @ルートCD, @着地CD
/* PPCC表示 20241114 H.Kuriyama-S */
        , @Freight区分
/* PPCC表示 20241114 H.Kuriyama-E */
        , @原価項目CD, @原価項目通貨CD, @原価項目単位CD, @原価項目単価
        , @備考, NULL, NULL, NULL, NULL,  NULL
        , MAX(CASE WHEN No = 1 THEN SurchargeCD END), MAX(CASE WHEN No = 1 THEN SurchargeTuukaTaniCD END), MAX(CASE WHEN No = 1 THEN SurchargeGenkaTaniCD END), MAX(CASE WHEN No = 1 THEN SurchargeTanka END)
        , MAX(CASE WHEN No = 2 THEN SurchargeCD END), MAX(CASE WHEN No = 2 THEN SurchargeTuukaTaniCD END), MAX(CASE WHEN No = 2 THEN SurchargeGenkaTaniCD END), MAX(CASE WHEN No = 2 THEN SurchargeTanka END)
        , MAX(CASE WHEN No = 3 THEN SurchargeCD END), MAX(CASE WHEN No = 3 THEN SurchargeTuukaTaniCD END), MAX(CASE WHEN No = 3 THEN SurchargeGenkaTaniCD END), MAX(CASE WHEN No = 3 THEN SurchargeTanka END)
        , MAX(CASE WHEN No = 4 THEN SurchargeCD END), MAX(CASE WHEN No = 4 THEN SurchargeTuukaTaniCD END), MAX(CASE WHEN No = 4 THEN SurchargeGenkaTaniCD END), MAX(CASE WHEN No = 4 THEN SurchargeTanka END)
        , MAX(CASE WHEN No = 5 THEN SurchargeCD END), MAX(CASE WHEN No = 5 THEN SurchargeTuukaTaniCD END), MAX(CASE WHEN No = 5 THEN SurchargeGenkaTaniCD END), MAX(CASE WHEN No = 5 THEN SurchargeTanka END)
        , MAX(CASE WHEN No = 6 THEN SurchargeCD END), MAX(CASE WHEN No = 6 THEN SurchargeTuukaTaniCD END), MAX(CASE WHEN No = 6 THEN SurchargeGenkaTaniCD END), MAX(CASE WHEN No = 6 THEN SurchargeTanka END)
        , MAX(CASE WHEN No = 7 THEN SurchargeCD END), MAX(CASE WHEN No = 7 THEN SurchargeTuukaTaniCD END), MAX(CASE WHEN No = 7 THEN SurchargeGenkaTaniCD END), MAX(CASE WHEN No = 7 THEN SurchargeTanka END)
        , MAX(CASE WHEN No = 8 THEN SurchargeCD END), MAX(CASE WHEN No = 8 THEN SurchargeTuukaTaniCD END), MAX(CASE WHEN No = 8 THEN SurchargeGenkaTaniCD END), MAX(CASE WHEN No = 8 THEN SurchargeTanka END)
        , MAX(CASE WHEN No = 9 THEN SurchargeCD END), MAX(CASE WHEN No = 9 THEN SurchargeTuukaTaniCD END), MAX(CASE WHEN No = 9 THEN SurchargeGenkaTaniCD END), MAX(CASE WHEN No = 9 THEN SurchargeTanka END)
        , MAX(CASE WHEN No = 10 THEN SurchargeCD END), MAX(CASE WHEN No = 10 THEN SurchargeTuukaTaniCD END), MAX(CASE WHEN No = 10 THEN SurchargeGenkaTaniCD END), MAX(CASE WHEN No = 10 THEN SurchargeTanka END)
        , MAX(CASE WHEN No = 11 THEN SurchargeCD END), MAX(CASE WHEN No = 11 THEN SurchargeTuukaTaniCD END), MAX(CASE WHEN No = 11 THEN SurchargeGenkaTaniCD END), MAX(CASE WHEN No = 11 THEN SurchargeTanka END)
        , MAX(CASE WHEN No = 12 THEN SurchargeCD END), MAX(CASE WHEN No = 12 THEN SurchargeTuukaTaniCD END), MAX(CASE WHEN No = 12 THEN SurchargeGenkaTaniCD END), MAX(CASE WHEN No = 12 THEN SurchargeTanka END)
        , MAX(CASE WHEN No = 13 THEN SurchargeCD END), MAX(CASE WHEN No = 13 THEN SurchargeTuukaTaniCD END), MAX(CASE WHEN No = 13 THEN SurchargeGenkaTaniCD END), MAX(CASE WHEN No = 13 THEN SurchargeTanka END)
        , MAX(CASE WHEN No = 14 THEN SurchargeCD END), MAX(CASE WHEN No = 14 THEN SurchargeTuukaTaniCD END), MAX(CASE WHEN No = 14 THEN SurchargeGenkaTaniCD END), MAX(CASE WHEN No = 14 THEN SurchargeTanka END)
        , MAX(CASE WHEN No = 15 THEN SurchargeCD END), MAX(CASE WHEN No = 15 THEN SurchargeTuukaTaniCD END), MAX(CASE WHEN No = 15 THEN SurchargeGenkaTaniCD END), MAX(CASE WHEN No = 15 THEN SurchargeTanka END)
        , MAX(CASE WHEN No = 16 THEN SurchargeCD END), MAX(CASE WHEN No = 16 THEN SurchargeTuukaTaniCD END), MAX(CASE WHEN No = 16 THEN SurchargeGenkaTaniCD END), MAX(CASE WHEN No = 16 THEN SurchargeTanka END)
        , MAX(CASE WHEN No = 17 THEN SurchargeCD END), MAX(CASE WHEN No = 17 THEN SurchargeTuukaTaniCD END), MAX(CASE WHEN No = 17 THEN SurchargeGenkaTaniCD END), MAX(CASE WHEN No = 17 THEN SurchargeTanka END)
        , MAX(CASE WHEN No = 18 THEN SurchargeCD END), MAX(CASE WHEN No = 18 THEN SurchargeTuukaTaniCD END), MAX(CASE WHEN No = 18 THEN SurchargeGenkaTaniCD END), MAX(CASE WHEN No = 18 THEN SurchargeTanka END)
        , MAX(CASE WHEN No = 19 THEN SurchargeCD END), MAX(CASE WHEN No = 19 THEN SurchargeTuukaTaniCD END), MAX(CASE WHEN No = 19 THEN SurchargeGenkaTaniCD END), MAX(CASE WHEN No = 19 THEN SurchargeTanka END)
        , MAX(CASE WHEN No = 20 THEN SurchargeCD END), MAX(CASE WHEN No = 20 THEN SurchargeTuukaTaniCD END), MAX(CASE WHEN No = 20 THEN SurchargeGenkaTaniCD END), MAX(CASE WHEN No = 20 THEN SurchargeTanka END)
        , NULL, NULL, @原価項目通貨CD, @原価項目単価, @原価項目通貨CD, @原価項目単価 + ISNULL(@売価_BASEFREIGHT単価,0)
		, @FreeTime, @FreeTime備考, @合計概算, @売価_粗利, @売価_粗利率, NULL
	    , NULL,NULL,NULL,NULL,'0'
		-- 並び順
		, @契約期間開始日, @契約期間終了日, @発地CD, @船社CD, @ルートCD, @着地CD, @FreeTime, @原価項目単位CD
        ,'1'       -- FAK_FLG
        ,@請求先CD --仕入請求先CD
        ,GETDATE() -- CrtDatetime
        ,'WK_MITUMORI_DETAIL_CREATE'          -- CrtPgmID
        ,NULL          -- CrtUserID
        ,NULL          -- UpdDatetime
        ,NULL          -- UpdPgmID
        ,NULL          -- UpdUserID
	    --売価更新処理を追加 2025/11/27 Totec-S
        ,NULL          -- 売価_CHARGE単価01
	    ,NULL          -- 売価_CHARGE単価02
	    ,NULL          -- 売価_CHARGE単価03
	    ,NULL          -- 売価_CHARGE単価04
	    ,NULL          -- 売価_CHARGE単価05
	    ,NULL          -- 売価_CHARGE単価06
	    ,NULL          -- 売価_CHARGE単価07
	    ,NULL          -- 売価_CHARGE単価08
	    ,NULL          -- 売価_CHARGE単価09
	    ,NULL          -- 売価_CHARGE単価10
	    ,NULL          -- 売価_CHARGE単価11
	    ,NULL          -- 売価_CHARGE単価12
	    ,NULL          -- 売価_CHARGE単価13
	    ,NULL          -- 売価_CHARGE単価14
	    ,NULL          -- 売価_CHARGE単価15
	    ,NULL          -- 売価_CHARGE単価16
	    ,NULL          -- 売価_CHARGE単価17
	    ,NULL          -- 売価_CHARGE単価18
	    ,NULL          -- 売価_CHARGE単価19
	    ,NULL          -- 売価_CHARGE単価
        ,NULL          -- 売価_GRI単価
        ,NULL          -- 売価_BASEFREIGHT単価
	    --売価更新処理を追加 2025/11/27 Totec-E
      FROM
        #TEMP_WK_MITUMORI_DETAIL_CREATE_SIIRE;

	  -- 売価の登録処理
	  
/* 20240827 売価の合計概算GRIから単価分をマイナスし、売価粗利と売価粗利率を再計算  kuriyama-S */
/* 20240827 格納変数に再計算した値を各々セット。売価のGRI単価は0をセット */
      SET @売価_再計算_合計概算 = @売価_合計概算 - IIF(@売価_GRI通貨CD = 'JPY', @売価_GRI単価, @売価_GRI単価 * @売価_TTS単価)
      SET @売価_再計算_粗利 = @売価_再計算_合計概算 - @合計概算
      SET @売価_再計算_粗利率 = IIF(@売価_再計算_合計概算 = 0,0,(@売価_再計算_粗利/@売価_再計算_合計概算))
     /* 20241112 売価運賃の初期値を0に変更  kuriyama-S */
--      SET @売価_再計算_GRI単価 = NULL
      SET @売価_再計算_GRI単価 = 0  
     /* 20241112 売価運賃の初期値を0に変更  kuriyama-E */
/* 20240827 売価の合計概算GRIから単価分をマイナスし、売価粗利と売価粗利率を再計算  kuriyama-E */
	  
	  
      INSERT INTO WKWK_見積明細情報
      SELECT 
          @WKWK_管理NO,@in_wk_kanri_no, @in_tanto, '売価タリフ', @管理NO, @in_tanto, @処理区分, NULL, '0000', NULL
        /* 2024/07/30 売価タリフデータにも請求先CDをセットする Kuriyama-S */
--        , @貨物区分, @契約顧客区分, NULL --@請求先CD
        , @貨物区分, @契約顧客区分, @請求先CD
        /* 2024/07/30 請求先CDをセットする Kuriyama-S */
        , @成約先状況1, @成約先状況2, @成約先状況3, @成約先状況4, @成約先状況5, NULL
        , @作業形態CD, NULL, @契約期間開始日, @契約期間終了日
        , @発地CD, @船社CD, @ルートCD, @着地CD
/* PPCC表示 20241114 H.Kuriyama-S */
        , @Freight区分
/* PPCC表示 20241114 H.Kuriyama-E */
        , '2000', @売価_GRI通貨CD, @原価項目単位CD, @売価_GRI単価 --請求項目
        , @備考, NULL, NULL, NULL, NULL,  NULL
        , MAX(CASE WHEN No = 1 THEN SurchargeCD END), MAX(CASE WHEN No = 1 THEN SurchargeTuukaTaniCD END), MAX(CASE WHEN No = 1 THEN SurchargeGenkaTaniCD END), MAX(CASE WHEN No = 1 THEN SurchargeTanka END)
        , MAX(CASE WHEN No = 2 THEN SurchargeCD END), MAX(CASE WHEN No = 2 THEN SurchargeTuukaTaniCD END), MAX(CASE WHEN No = 2 THEN SurchargeGenkaTaniCD END), MAX(CASE WHEN No = 2 THEN SurchargeTanka END)
        , MAX(CASE WHEN No = 3 THEN SurchargeCD END), MAX(CASE WHEN No = 3 THEN SurchargeTuukaTaniCD END), MAX(CASE WHEN No = 3 THEN SurchargeGenkaTaniCD END), MAX(CASE WHEN No = 3 THEN SurchargeTanka END)
        , MAX(CASE WHEN No = 4 THEN SurchargeCD END), MAX(CASE WHEN No = 4 THEN SurchargeTuukaTaniCD END), MAX(CASE WHEN No = 4 THEN SurchargeGenkaTaniCD END), MAX(CASE WHEN No = 4 THEN SurchargeTanka END)
        , MAX(CASE WHEN No = 5 THEN SurchargeCD END), MAX(CASE WHEN No = 5 THEN SurchargeTuukaTaniCD END), MAX(CASE WHEN No = 5 THEN SurchargeGenkaTaniCD END), MAX(CASE WHEN No = 5 THEN SurchargeTanka END)
        , MAX(CASE WHEN No = 6 THEN SurchargeCD END), MAX(CASE WHEN No = 6 THEN SurchargeTuukaTaniCD END), MAX(CASE WHEN No = 6 THEN SurchargeGenkaTaniCD END), MAX(CASE WHEN No = 6 THEN SurchargeTanka END)
        , MAX(CASE WHEN No = 7 THEN SurchargeCD END), MAX(CASE WHEN No = 7 THEN SurchargeTuukaTaniCD END), MAX(CASE WHEN No = 7 THEN SurchargeGenkaTaniCD END), MAX(CASE WHEN No = 7 THEN SurchargeTanka END)
        , MAX(CASE WHEN No = 8 THEN SurchargeCD END), MAX(CASE WHEN No = 8 THEN SurchargeTuukaTaniCD END), MAX(CASE WHEN No = 8 THEN SurchargeGenkaTaniCD END), MAX(CASE WHEN No = 8 THEN SurchargeTanka END)
        , MAX(CASE WHEN No = 9 THEN SurchargeCD END), MAX(CASE WHEN No = 9 THEN SurchargeTuukaTaniCD END), MAX(CASE WHEN No = 9 THEN SurchargeGenkaTaniCD END), MAX(CASE WHEN No = 9 THEN SurchargeTanka END)
        , MAX(CASE WHEN No = 10 THEN SurchargeCD END), MAX(CASE WHEN No = 10 THEN SurchargeTuukaTaniCD END), MAX(CASE WHEN No = 10 THEN SurchargeGenkaTaniCD END), MAX(CASE WHEN No = 10 THEN SurchargeTanka END)
        , MAX(CASE WHEN No = 11 THEN SurchargeCD END), MAX(CASE WHEN No = 11 THEN SurchargeTuukaTaniCD END), MAX(CASE WHEN No = 11 THEN SurchargeGenkaTaniCD END), MAX(CASE WHEN No = 11 THEN SurchargeTanka END)
        , MAX(CASE WHEN No = 12 THEN SurchargeCD END), MAX(CASE WHEN No = 12 THEN SurchargeTuukaTaniCD END), MAX(CASE WHEN No = 12 THEN SurchargeGenkaTaniCD END), MAX(CASE WHEN No = 12 THEN SurchargeTanka END)
        , MAX(CASE WHEN No = 13 THEN SurchargeCD END), MAX(CASE WHEN No = 13 THEN SurchargeTuukaTaniCD END), MAX(CASE WHEN No = 13 THEN SurchargeGenkaTaniCD END), MAX(CASE WHEN No = 13 THEN SurchargeTanka END)
        , MAX(CASE WHEN No = 14 THEN SurchargeCD END), MAX(CASE WHEN No = 14 THEN SurchargeTuukaTaniCD END), MAX(CASE WHEN No = 14 THEN SurchargeGenkaTaniCD END), MAX(CASE WHEN No = 14 THEN SurchargeTanka END)
        , MAX(CASE WHEN No = 15 THEN SurchargeCD END), MAX(CASE WHEN No = 15 THEN SurchargeTuukaTaniCD END), MAX(CASE WHEN No = 15 THEN SurchargeGenkaTaniCD END), MAX(CASE WHEN No = 15 THEN SurchargeTanka END)
        , MAX(CASE WHEN No = 16 THEN SurchargeCD END), MAX(CASE WHEN No = 16 THEN SurchargeTuukaTaniCD END), MAX(CASE WHEN No = 16 THEN SurchargeGenkaTaniCD END), MAX(CASE WHEN No = 16 THEN SurchargeTanka END)
        , MAX(CASE WHEN No = 17 THEN SurchargeCD END), MAX(CASE WHEN No = 17 THEN SurchargeTuukaTaniCD END), MAX(CASE WHEN No = 17 THEN SurchargeGenkaTaniCD END), MAX(CASE WHEN No = 17 THEN SurchargeTanka END)
        , MAX(CASE WHEN No = 18 THEN SurchargeCD END), MAX(CASE WHEN No = 18 THEN SurchargeTuukaTaniCD END), MAX(CASE WHEN No = 18 THEN SurchargeGenkaTaniCD END), MAX(CASE WHEN No = 18 THEN SurchargeTanka END)
        , MAX(CASE WHEN No = 19 THEN SurchargeCD END), MAX(CASE WHEN No = 19 THEN SurchargeTuukaTaniCD END), MAX(CASE WHEN No = 19 THEN SurchargeGenkaTaniCD END), MAX(CASE WHEN No = 19 THEN SurchargeTanka END)
        , MAX(CASE WHEN No = 20 THEN SurchargeCD END), MAX(CASE WHEN No = 20 THEN SurchargeTuukaTaniCD END), MAX(CASE WHEN No = 20 THEN SurchargeGenkaTaniCD END), MAX(CASE WHEN No = 20 THEN SurchargeTanka END)

/* 20240827 売価の合計概算GRIから単価分をマイナスし、売価粗利と売価粗利率を再計算 kuriyama-S */
/* 20240827 再計算後の各値をセット */
--      , @売価_TTS通貨CD, @売価_TTS単価, @売価_BASEFREIGHT通貨CD, @売価_BASEFREIGHT単価, @売価_GRI通貨CD, @売価_GRI単価
--		, @FreeTime, @FreeTime備考, @売価_合計概算, @売価_粗利, @売価_粗利率 ,@売価_サーチャージ改定日 
        , @売価_TTS通貨CD, @売価_TTS単価, @売価_BASEFREIGHT通貨CD, @売価_BASEFREIGHT単価, @売価_GRI通貨CD, @売価_再計算_GRI単価
        , @FreeTime, @FreeTime備考, @売価_再計算_合計概算, @売価_再計算_粗利, @売価_再計算_粗利率 ,@売価_サーチャージ改定日 
/* 20240827 売価の合計概算GRIから単価分をマイナスし、売価粗利と売価粗利率を再計算 kuriyama-E */

	    , NULL,NULL,NULL,NULL,'0'
		-- 並び順（仕入れと同じ）
		, @契約期間開始日, @契約期間終了日, @発地CD, @船社CD, @ルートCD, @着地CD, @FreeTime, @原価項目単位CD
         ,'1'       -- FAK_FLG
        ,@請求先CD --仕入請求先CD
        ,GETDATE() -- CrtDatetime
        ,'WK_MITUMORI_DETAIL_CREATE'          -- CrtPgmID
        ,NULL          -- CrtUserID
        ,NULL          -- UpdDatetime
        ,NULL          -- UpdPgmID
        ,NULL          -- UpdUserID
		--売価更新処理を追加 2025/11/27 Totec-S
        ,MAX(CASE WHEN No = 1 THEN SurchargeZenkaiTanka END) -- 売価_CHARGE単価01
	    ,MAX(CASE WHEN No = 2 THEN SurchargeZenkaiTanka END) -- 売価_CHARGE単価02
	    ,MAX(CASE WHEN No = 3 THEN SurchargeZenkaiTanka END) -- 売価_CHARGE単価03
	    ,MAX(CASE WHEN No = 4 THEN SurchargeZenkaiTanka END) -- 売価_CHARGE単価04
	    ,MAX(CASE WHEN No = 5 THEN SurchargeZenkaiTanka END) -- 売価_CHARGE単価05
	    ,MAX(CASE WHEN No = 6 THEN SurchargeZenkaiTanka END) -- 売価_CHARGE単価06
	    ,MAX(CASE WHEN No = 7 THEN SurchargeZenkaiTanka END) -- 売価_CHARGE単価07
	    ,MAX(CASE WHEN No = 8 THEN SurchargeZenkaiTanka END) -- 売価_CHARGE単価08
	    ,MAX(CASE WHEN No = 9 THEN SurchargeZenkaiTanka END) -- 売価_CHARGE単価09
	    ,MAX(CASE WHEN No = 10 THEN SurchargeZenkaiTanka END) -- 売価_CHARGE単価10
	    ,MAX(CASE WHEN No = 11 THEN SurchargeZenkaiTanka END) -- 売価_CHARGE単価11
	    ,MAX(CASE WHEN No = 12 THEN SurchargeZenkaiTanka END) -- 売価_CHARGE単価12
	    ,MAX(CASE WHEN No = 13 THEN SurchargeZenkaiTanka END) -- 売価_CHARGE単価13
	    ,MAX(CASE WHEN No = 14 THEN SurchargeZenkaiTanka END) -- 売価_CHARGE単価14
	    ,MAX(CASE WHEN No = 15 THEN SurchargeZenkaiTanka END) -- 売価_CHARGE単価15
	    ,MAX(CASE WHEN No = 16 THEN SurchargeZenkaiTanka END) -- 売価_CHARGE単価16
	    ,MAX(CASE WHEN No = 17 THEN SurchargeZenkaiTanka END) -- 売価_CHARGE単価17
	    ,MAX(CASE WHEN No = 18 THEN SurchargeZenkaiTanka END) -- 売価_CHARGE単価18
	    ,MAX(CASE WHEN No = 19 THEN SurchargeZenkaiTanka END) -- 売価_CHARGE単価19
	    ,MAX(CASE WHEN No = 20 THEN SurchargeZenkaiTanka END) -- 売価_CHARGE単価20
        ,@売価_GRI単価_前回          -- 売価_GRI単価
        ,@売価_BASEFREIGHT単価_前回   -- 売価_BASEFREIGHT単価
		--売価更新処理を追加 2025/11/27 Totec-E
      FROM
        #TEMP_WK_MITUMORI_DETAIL_CREATE_BAIKA;
 
      --売価更新処理を追加 2025/11/27 Totec-S
	  INSERT INTO @TankaItems (項目名, CD, 単価, WKWK_管理NO, WK_管理NO, 管理NO, 仕入売価)
	  SELECT V.項目名, V.CD, V.単価, V.WKWK_管理NO, V.WK_管理NO, V.管理NO, V.仕入売価
	    FROM WKWK_見積明細情報 WKWK
	   CROSS APPLY (
			VALUES
				  ('CHARGE01', WKWK.CHARGECD1, WKWK.売価_CHARGE単価01, WKWK.WKWK_管理NO, WKWK.WK_管理NO, WKWK.管理NO, WKWK.仕入売価)
				, ('CHARGE02', WKWK.CHARGECD2, WKWK.売価_CHARGE単価02, WKWK.WKWK_管理NO, WKWK.WK_管理NO, WKWK.管理NO, WKWK.仕入売価)
				, ('CHARGE03', WKWK.CHARGECD3, WKWK.売価_CHARGE単価03, WKWK.WKWK_管理NO, WKWK.WK_管理NO, WKWK.管理NO, WKWK.仕入売価)
				, ('CHARGE04', WKWK.CHARGECD4, WKWK.売価_CHARGE単価04, WKWK.WKWK_管理NO, WKWK.WK_管理NO, WKWK.管理NO, WKWK.仕入売価)
				, ('CHARGE05', WKWK.CHARGECD5, WKWK.売価_CHARGE単価05, WKWK.WKWK_管理NO, WKWK.WK_管理NO, WKWK.管理NO, WKWK.仕入売価)
				, ('CHARGE06', WKWK.CHARGECD6, WKWK.売価_CHARGE単価06, WKWK.WKWK_管理NO, WKWK.WK_管理NO, WKWK.管理NO, WKWK.仕入売価)
				, ('CHARGE07', WKWK.CHARGECD7, WKWK.売価_CHARGE単価07, WKWK.WKWK_管理NO, WKWK.WK_管理NO, WKWK.管理NO, WKWK.仕入売価)
				, ('CHARGE08', WKWK.CHARGECD8, WKWK.売価_CHARGE単価08, WKWK.WKWK_管理NO, WKWK.WK_管理NO, WKWK.管理NO, WKWK.仕入売価)
				, ('CHARGE09', WKWK.CHARGECD9, WKWK.売価_CHARGE単価09, WKWK.WKWK_管理NO, WKWK.WK_管理NO, WKWK.管理NO, WKWK.仕入売価)
				, ('CHARGE10', WKWK.CHARGECD10, WKWK.売価_CHARGE単価10, WKWK.WKWK_管理NO, WKWK.WK_管理NO, WKWK.管理NO, WKWK.仕入売価)
				, ('CHARGE11', WKWK.CHARGECD11, WKWK.売価_CHARGE単価11, WKWK.WKWK_管理NO, WKWK.WK_管理NO, WKWK.管理NO, WKWK.仕入売価)
				, ('CHARGE12', WKWK.CHARGECD12, WKWK.売価_CHARGE単価12, WKWK.WKWK_管理NO, WKWK.WK_管理NO, WKWK.管理NO, WKWK.仕入売価)
				, ('CHARGE13', WKWK.CHARGECD13, WKWK.売価_CHARGE単価13, WKWK.WKWK_管理NO, WKWK.WK_管理NO, WKWK.管理NO, WKWK.仕入売価)
				, ('CHARGE14', WKWK.CHARGECD14, WKWK.売価_CHARGE単価14, WKWK.WKWK_管理NO, WKWK.WK_管理NO, WKWK.管理NO, WKWK.仕入売価)
				, ('CHARGE15', WKWK.CHARGECD15, WKWK.売価_CHARGE単価15, WKWK.WKWK_管理NO, WKWK.WK_管理NO, WKWK.管理NO, WKWK.仕入売価)
				, ('CHARGE16', WKWK.CHARGECD16, WKWK.売価_CHARGE単価16, WKWK.WKWK_管理NO, WKWK.WK_管理NO, WKWK.管理NO, WKWK.仕入売価)
				, ('CHARGE17', WKWK.CHARGECD17, WKWK.売価_CHARGE単価17, WKWK.WKWK_管理NO, WKWK.WK_管理NO, WKWK.管理NO, WKWK.仕入売価)
				, ('CHARGE18', WKWK.CHARGECD18, WKWK.売価_CHARGE単価18, WKWK.WKWK_管理NO, WKWK.WK_管理NO, WKWK.管理NO, WKWK.仕入売価)
				, ('CHARGE19', WKWK.CHARGECD19, WKWK.売価_CHARGE単価19, WKWK.WKWK_管理NO, WKWK.WK_管理NO, WKWK.管理NO, WKWK.仕入売価)
				, ('CHARGE20', WKWK.CHARGECD20, WKWK.売価_CHARGE単価20, WKWK.WKWK_管理NO, WKWK.WK_管理NO, WKWK.管理NO, WKWK.仕入売価)
				, ('GRI', '', WKWK.売価_GRI単価, WKWK.WKWK_管理NO, WKWK.WK_管理NO, WKWK.管理NO, WKWK.仕入売価)
				, ('BASEFREIGHT', '', WKWK.売価_BASEFREIGHT単価, WKWK.WKWK_管理NO, WKWK.WK_管理NO, WKWK.管理NO, WKWK.仕入売価)
      ) AS V(項目名, CD, 単価, WKWK_管理NO, WK_管理NO, 管理NO, 仕入売価)
      WHERE WKWK.WKWK_管理NO = @WKWK_管理NO
	    AND WKWK.WK_管理NO = @in_wk_kanri_no
		AND WKWK.管理NO = @管理NO
		AND WKWK.仕入売価 = '売価タリフ'
      --売価更新処理を追加 2025/11/27 Totec-E

      -- 次レコード読み込み
      FETCH NEXT FROM cur
        INTO
          @管理NO
        , @貨物区分, @契約顧客区分, @請求先CD
        , @成約先状況1, @成約先状況2, @成約先状況3, @成約先状況4, @成約先状況5
        , @作業形態CD, @契約期間開始日, @契約期間終了日
        , @原価項目CD, @原価項目通貨CD, @原価項目単位CD, @原価項目単価
        , @備考, @発地CD, @船社CD, @ルートCD, @着地CD
/* PPCC表示 20241114 H.Kuriyama-S */
        , @Freight区分
/* PPCC表示 20241114 H.Kuriyama-E */
        , @DOCFEECD, @DOCFEE通貨CD, @DOCFEE原価CD, @DOCFEE単価
        , @DOCFEE2CD, @DOCFEE2通貨CD, @DOCFEE2原価CD, @DOCFEE2単価
        , @THCCD, @THC通貨CD, @THC原価CD, @THC単価
        , @LSSCD, @LSS通貨CD, @LSS原価CD, @LSS単価
        , @FAFCD, @FAF通貨CD, @FAF原価CD, @FAF単価
        , @YASCD, @YAS通貨CD, @YAS原価CD, @YAS単価
        , @EBSCD, @EBS通貨CD, @EBS原価CD, @EBS単価
        , @CICCD, @CIC通貨CD, @CIC原価CD, @CIC単価
        , @EMCCD, @EMC通貨CD, @EMC原価CD, @EMC単価
        , @PCSCD, @PCS通貨CD, @PCS原価CD, @PCS単価
        , @OBSCD, @OBS通貨CD, @OBS原価CD, @OBS単価
        , @PSFCD ,@PSF通貨CD, @PSF原価CD, @PSF単価
        , @PSSCD, @PSS通貨CD, @PSS原価CD, @PSS単価
        , @SEALFEECD, @SEALFEE通貨CD, @SEALFEE原価CD, @SEALFEE単価
        , @CMLCD, @CML通貨CD, @CML原価CD, @CML単価
        , @AMSCD, @AMS通貨CD, @AMS原価CD, @AMS単価
        , @EFFCD, @EFF通貨CD, @EFF原価CD, @EFF単価
        , @CAFCD, @CAF通貨CD, @CAF原価CD, @CAF単価
        , @CRCCD, @CRC通貨CD, @CRC原価CD, @CRC単価
        , @T_SCD, @T_S通貨CD, @T_S原価CD, @T_S単価
        , @ADDITIONALCD, @ADDITIONAL通貨CD, @ADDITIONAL原価CD, @ADDITIONAL単価
        , @HDSCD, @HDS通貨CD, @HDS原価CD, @HDS単価
        , @D_O交換費用2CD, @D_O交換費用2通貨CD, @D_O交換費用2原価CD, @D_O交換費用2単価
        , @EMC2CD, @EMC2通貨CD, @EMC2原価CD, @EMC2単価
        , @FAF_YAS_EBSCD, @FAF_YAS_EBS通貨CD, @FAF_YAS_EBS原価CD, @FAF_YAS_EBS単価
        , @SPCGCD, @SPCG通貨CD, @SPCG原価CD, @SPCG単価
        , @予備4CD, @予備4通貨CD, @予備4原価CD, @予備4単価
        , @予備5CD, @予備5通貨CD, @予備5原価CD, @予備5単価
        , @予備6CD, @予備6通貨CD, @予備6原価CD, @予備6単価
        , @予備7CD, @予備7通貨CD, @予備7原価CD, @予備7単価
        , @予備8CD, @予備8通貨CD, @予備8原価CD, @予備8単価
        , @予備9CD, @予備9通貨CD, @予備9原価CD, @予備9単価
        , @予備10CD, @予備10通貨CD, @予備10原価CD, @予備10単価
        , @予備11CD, @予備11通貨CD, @予備11原価CD, @予備11単価
        , @FreeTime, @FreeTime備考, @外貨合計, @円合計
		-- 売価情報
		, @売価_DOCFEECD, @売価_DOCFEE通貨CD, @売価_DOCFEE原価CD, @売価_DOCFEE単価
        , @売価_DOCFEE2CD, @売価_DOCFEE2通貨CD, @売価_DOCFEE2原価CD, @売価_DOCFEE2単価
        , @売価_THCCD, @売価_THC通貨CD, @売価_THC原価CD, @売価_THC単価
        , @売価_LSSCD, @売価_LSS通貨CD, @売価_LSS原価CD, @売価_LSS単価
        , @売価_FAFCD, @売価_FAF通貨CD, @売価_FAF原価CD, @売価_FAF単価
        , @売価_YASCD, @売価_YAS通貨CD, @売価_YAS原価CD, @売価_YAS単価
        , @売価_EBSCD, @売価_EBS通貨CD, @売価_EBS原価CD, @売価_EBS単価
        , @売価_CICCD, @売価_CIC通貨CD, @売価_CIC原価CD, @売価_CIC単価
        , @売価_EMCCD, @売価_EMC通貨CD, @売価_EMC原価CD, @売価_EMC単価
        , @売価_PCSCD, @売価_PCS通貨CD, @売価_PCS原価CD, @売価_PCS単価
        , @売価_OBSCD, @売価_OBS通貨CD, @売価_OBS原価CD, @売価_OBS単価
        , @売価_PSFCD, @売価_PSF通貨CD, @売価_PSF原価CD, @売価_PSF単価
        , @売価_PSSCD, @売価_PSS通貨CD, @売価_PSS原価CD, @売価_PSS単価
        , @売価_SEALFEECD, @売価_SEALFEE通貨CD, @売価_SEALFEE原価CD, @売価_SEALFEE単価
        , @売価_CMLCD, @売価_CML通貨CD, @売価_CML原価CD, @売価_CML単価
        , @売価_AMSCD, @売価_AMS通貨CD, @売価_AMS原価CD, @売価_AMS単価
        , @売価_EFFCD, @売価_EFF通貨CD, @売価_EFF原価CD, @売価_EFF単価
        , @売価_CAFCD, @売価_CAF通貨CD, @売価_CAF原価CD, @売価_CAF単価
        , @売価_CRCCD, @売価_CRC通貨CD, @売価_CRC原価CD, @売価_CRC単価
        , @売価_T_SCD, @売価_T_S通貨CD, @売価_T_S原価CD, @売価_T_S単価
        , @売価_ADDITIONALCD, @売価_ADDITIONAL通貨CD, @売価_ADDITIONAL原価CD, @売価_ADDITIONAL単価
        , @売価_HDSCD, @売価_HDS通貨CD, @売価_HDS原価CD, @売価_HDS単価
        , @売価_D_O交換費用2CD, @売価_D_O交換費用2通貨CD, @売価_D_O交換費用2原価CD, @売価_D_O交換費用2単価
        , @売価_EMC2CD, @売価_EMC2通貨CD, @売価_EMC2原価CD, @売価_EMC2単価
        , @売価_FAF_YAS_EBSCD, @売価_FAF_YAS_EBS通貨CD, @売価_FAF_YAS_EBS原価CD, @売価_FAF_YAS_EBS単価
        , @売価_SPCGCD, @売価_SPCG通貨CD, @売価_SPCG原価CD, @売価_SPCG単価
        , @売価_予備4CD, @売価_予備4通貨CD, @売価_予備4原価CD, @売価_予備4単価
        , @売価_予備5CD, @売価_予備5通貨CD, @売価_予備5原価CD, @売価_予備5単価
        , @売価_予備6CD, @売価_予備6通貨CD, @売価_予備6原価CD, @売価_予備6単価
        , @売価_予備7CD, @売価_予備7通貨CD, @売価_予備7原価CD, @売価_予備7単価
        , @売価_予備8CD, @売価_予備8通貨CD, @売価_予備8原価CD, @売価_予備8単価
        , @売価_予備9CD, @売価_予備9通貨CD, @売価_予備9原価CD, @売価_予備9単価
        , @売価_予備10CD, @売価_予備10通貨CD, @売価_予備10原価CD, @売価_予備10単価
        , @売価_予備11CD, @売価_予備11通貨CD, @売価_予備11原価CD, @売価_予備11単価
        , @売価_BASEFREIGHT通貨CD, @売価_BASEFREIGHT単価, @売価_GRI通貨CD, @売価_GRI単価,@売価_TTS通貨CD, @売価_TTS単価
		, @売価_合計概算, @売価_粗利,@売価_粗利率;
    END;

    --2023/11/8  WKWK_見積明細情報からWK_見積明細情報に移行する処理 Nomoto-S

    -- CHARGECDの横位置を格納する一時領域作成
    IF OBJECT_ID(N'tempdb..#TEMP_CHARGECD_RETSU', N'U') IS NOT NULL
      DROP TABLE #TEMP_CHARGECD_RETSU;
    CREATE TABLE #TEMP_CHARGECD_RETSU(
      SurchargeCD NVARCHAR(4)
    , NO   INT  
    );

    INSERT INTO #TEMP_CHARGECD_RETSU
    SELECT A.CHARGECD
          ,A.SORT_KEY
      FROM V_AIT_WK_見積明細情報縦 A
     WHERE A.WK_管理NO = @in_wk_kanri_no   --★
  GROUP BY A.CHARGECD
          ,A.SORT_KEY
  ORDER BY A.SORT_KEY;

    DECLARE @WKWK_CHARGECD      nvarchar(4);
    DECLARE @CNT                INT;
    DECLARE @TEMP_NO            INT;


    DECLARE curCHARGECD CURSOR
      LOCAL FAST_FORWARD 
    FOR
      SELECT A.CHARGECD
        FROM V_AIT_WKWK_見積明細情報縦 A
       --★★★画面からわたって来た管理Noを入れる

   --2024/10/28 既に選択されている管理NOを除外する処理を追加 Nomoto-S
--       WHERE A.管理NO IN (SELECT value FROM STRING_SPLIT(@in_kanri_no, ','))

       WHERE A.管理NO IN (SELECT value 
                            FROM STRING_SPLIT(@in_kanri_no, ',') AS GAMEN_KANRINO
                           WHERE NOT EXISTS(SELECT *
                                              FROM WK_見積明細情報 WK_KANRINO
                                             WHERE WK_KANRINO.WK_管理NO= @in_wk_kanri_no
                                               AND WK_KANRINO.管理NO = GAMEN_KANRINO.value
                                           )
                        )

   --2024/10/28 既に選択されている管理NOを除外する処理を追加 Nomoto-E

    GROUP BY A.CHARGECD
            ,A.SORT_KEY
    ORDER BY A.SORT_KEY;

    OPEN curCHARGECD;
    -- 先頭レコード読み込み
    FETCH NEXT FROM curCHARGECD
     INTO @WKWK_CHARGECD

     WHILE @@FETCH_STATUS = 0
     BEGIN 

       SELECT @CNT = COUNT(*)
         FROM #TEMP_CHARGECD_RETSU
        WHERE SurchargeCD = @WKWK_CHARGECD;

       -- 存在しない時は追加
       IF @CNT = 0 
         BEGIN
           INSERT INTO #TEMP_CHARGECD_RETSU
                       (
                        SurchargeCD
                       ,NO
                       )
                VALUES
                       (
                        @WKWK_CHARGECD
                       ,(SELECT MAX(NO) + 1 FROM #TEMP_CHARGECD_RETSU)
                       )
         END
    -- 次のレコード読み込み
       FETCH NEXT FROM curCHARGECD
       INTO @WKWK_CHARGECD
     END

    -- ★ 21件以上のエラーチェックいるかも


    DECLARE @WKWK_WK_管理NO    nvarchar(36);
    DECLARE @WKWK_使用ユーザ   nvarchar(500);
    DECLARE @WKWK_仕入売価     nvarchar(5);
--    DECLARE @WKWK_管理NO    nvarchar(36);
    DECLARE @WKWK_担当者CD     nvarchar(30);
    DECLARE @WKWK_処理区分     nvarchar(1);
    DECLARE @WKWK_成約NO       nvarchar(12);
    DECLARE @WKWK_成約NO枝番   nvarchar(4);
    DECLARE @WKWK_成約NO行番   nvarchar(2);
    DECLARE @WKWK_貨物区分     nvarchar(1);
    DECLARE @WKWK_契約顧客区分 nvarchar(1);
    DECLARE @WKWK_請求先CD     nvarchar(9);
    DECLARE @WKWK_成約先状況1  nvarchar(50);
    DECLARE @WKWK_成約先状況2  nvarchar(50);
    DECLARE @WKWK_成約先状況3  nvarchar(50);
    DECLARE @WKWK_成約先状況4  nvarchar(50);
    DECLARE @WKWK_成約先状況5  nvarchar(50);
    DECLARE @WKWK_成約先状況6  nvarchar(50);
    DECLARE @WKWK_作業形態CD   nvarchar(4);
    DECLARE @WKWK_荷主CD       nvarchar(10);
    DECLARE @WKWK_契約期間開始日 DATE;
    DECLARE @WKWK_契約期間終了日 DATE;
    DECLARE @WKWK_発地CD         nvarchar(5);
    DECLARE @WKWK_船社CD         nvarchar(3);
    DECLARE @WKWK_ルートCD       nvarchar(5);
    DECLARE @WKWK_着地CD         nvarchar(5);
/* PPCC表示 20241114 H.Kuriyama-S */
    DECLARE @WKWK_Freight区分    nvarchar(2);
/* PPCC表示 20241114 H.Kuriyama-E */
    DECLARE @WKWK_請求項目CD     nvarchar(4);
    DECLARE @WKWK_請求項目通貨CD nvarchar(4);
    DECLARE @WKWK_請求項目単位CD nvarchar(4);
    DECLARE @WKWK_請求項目単価   DECIMAL(12, 0);
    DECLARE @WKWK_備考           nvarchar(100);
    DECLARE @WKWK_運送形態CD     nvarchar(4);
    DECLARE @WKWK_発地2CD        nvarchar(5);
    DECLARE @WKWK_発地2住所      nvarchar(100);
    DECLARE @WKWK_着地2CD        nvarchar(5);
    DECLARE @WKWK_着地2住所      nvarchar(100);

--    DECLARE @WKWK_CHARGECD      nvarchar(4);
    DECLARE @WKWK_CHARGE通貨単位CD nvarchar(4);
    DECLARE @WKWK_CHARGE単位CD  nvarchar(4);
    DECLARE @WKWK_CHARGE単価    DECIMAL(12, 0);

    DECLARE @WKWK_TTS通貨CD           nvarchar(4);
    DECLARE @WKWK_TTS単価             DECIMAL(12, 0);
    DECLARE @WKWK_BASEFREIGHT通貨CD   nvarchar(4);
    DECLARE @WKWK_BASEFREIGHT単価     DECIMAL(12, 0);
    DECLARE @WKWK_GRI通貨CD           nvarchar(4);
    DECLARE @WKWK_GRI単価             DECIMAL(12, 0);
    DECLARE @WKWK_FREETIME            nvarchar(10);
    DECLARE @WKWK_FREETIME備考        nvarchar(100);
    DECLARE @WKWK_合計概算            DECIMAL(12, 0);
    DECLARE @WKWK_粗利                DECIMAL(12, 0);
    DECLARE @WKWK_粗利率              DECIMAL(12, 0);
    DECLARE @WKWK_サーチャージ改定日  DATE;
    DECLARE @WKWK_D_O_CHARGECD         nvarchar(4);
    DECLARE @WKWK_D_O_CHARGE通貨単位CD nvarchar(4);
    DECLARE @WKWK_D_O_CHARGE単位CD     nvarchar(4);
    DECLARE @WKWK_D_O_CHARGE単価       DECIMAL(12, 0);
    DECLARE @WKWK_連携状態FLG          nvarchar(1);
    DECLARE @WKWK_並び順_契約期間開始日 DATE;
    DECLARE @WKWK_並び順_契約期間終了日 DATE;
    DECLARE @WKWK_並び順_発地CD         nvarchar(5);
    DECLARE @WKWK_並び順_船社CD         nvarchar(3);
    DECLARE @WKWK_並び順_ルートCD       nvarchar(5);
    DECLARE @WKWK_並び順_着地CD         nvarchar(5);
    DECLARE @WKWK_並び順_FREETIME       nvarchar(10);
    DECLARE @WKWK_並び順_請求項目単位CD nvarchar(4);
    DECLARE @WKWK_FAKフラグ             nvarchar(1);
    DECLARE @WKWK_仕入請求先CD          nvarchar(9);


    DECLARE @WK_CHARGECD1      nvarchar(4) =NULL;
    DECLARE @WK_CHARGE通貨単位CD1 nvarchar(4) =NULL;
    DECLARE @WK_CHARGE単位CD1  nvarchar(4) =NULL;
    DECLARE @WK_CHARGE単価1    DECIMAL(12, 0) =NULL;
    DECLARE @WK_CHARGECD2      nvarchar(4) =NULL;
    DECLARE @WK_CHARGE通貨単位CD2 nvarchar(4) =NULL;
    DECLARE @WK_CHARGE単位CD2  nvarchar(4) =NULL;
    DECLARE @WK_CHARGE単価2    DECIMAL(12, 0) =NULL;
    DECLARE @WK_CHARGECD3      nvarchar(4) =NULL;
    DECLARE @WK_CHARGE通貨単位CD3   nvarchar(4) =NULL;
    DECLARE @WK_CHARGE単位CD3       nvarchar(4) =NULL;
    DECLARE @WK_CHARGE単価3         DECIMAL(12, 0) =NULL;
    DECLARE @WK_CHARGECD4           nvarchar(4) =NULL;
    DECLARE @WK_CHARGE通貨単位CD4   nvarchar(4) =NULL;
    DECLARE @WK_CHARGE単位CD4       nvarchar(4) =NULL;
    DECLARE @WK_CHARGE単価4         DECIMAL(12, 0) =NULL;
    DECLARE @WK_CHARGECD5           nvarchar(4) =NULL;
    DECLARE @WK_CHARGE通貨単位CD5   nvarchar(4) =NULL;
    DECLARE @WK_CHARGE単位CD5       nvarchar(4) =NULL;
    DECLARE @WK_CHARGE単価5         DECIMAL(12, 0) =NULL;
    DECLARE @WK_CHARGECD6           nvarchar(4) =NULL;
    DECLARE @WK_CHARGE通貨単位CD6   nvarchar(4) =NULL;
    DECLARE @WK_CHARGE単位CD6       nvarchar(4) =NULL;
    DECLARE @WK_CHARGE単価6         DECIMAL(12, 0) =NULL;
    DECLARE @WK_CHARGECD7           nvarchar(4) =NULL;
    DECLARE @WK_CHARGE通貨単位CD7   nvarchar(4) =NULL;
    DECLARE @WK_CHARGE単位CD7       nvarchar(4) =NULL;
    DECLARE @WK_CHARGE単価7         DECIMAL(12, 0) =NULL;
    DECLARE @WK_CHARGECD8           nvarchar(4) =NULL;
    DECLARE @WK_CHARGE通貨単位CD8   nvarchar(4) =NULL;
    DECLARE @WK_CHARGE単位CD8       nvarchar(4) =NULL;
    DECLARE @WK_CHARGE単価8         DECIMAL(12, 0) =NULL;
    DECLARE @WK_CHARGECD9           nvarchar(4) =NULL;
    DECLARE @WK_CHARGE通貨単位CD9   nvarchar(4) =NULL;
    DECLARE @WK_CHARGE単位CD9       nvarchar(4) =NULL;
    DECLARE @WK_CHARGE単価9         DECIMAL(12, 0) =NULL;
    DECLARE @WK_CHARGECD10          nvarchar(4) =NULL;
    DECLARE @WK_CHARGE通貨単位CD10  nvarchar(4) =NULL;
    DECLARE @WK_CHARGE単位CD10      nvarchar(4) =NULL;
    DECLARE @WK_CHARGE単価10        DECIMAL(12, 0) =NULL;
    DECLARE @WK_CHARGECD11          nvarchar(4) =NULL;
    DECLARE @WK_CHARGE通貨単位CD11  nvarchar(4) =NULL;
    DECLARE @WK_CHARGE単位CD11      nvarchar(4) =NULL;
    DECLARE @WK_CHARGE単価11        DECIMAL(12, 0) =NULL;
    DECLARE @WK_CHARGECD12          nvarchar(4) =NULL;
    DECLARE @WK_CHARGE通貨単位CD12  nvarchar(4) =NULL;
    DECLARE @WK_CHARGE単位CD12      nvarchar(4) =NULL;
    DECLARE @WK_CHARGE単価12        DECIMAL(12, 0) =NULL;
    DECLARE @WK_CHARGECD13          nvarchar(4) =NULL;
    DECLARE @WK_CHARGE通貨単位CD13  nvarchar(4) =NULL;
    DECLARE @WK_CHARGE単位CD13      nvarchar(4) =NULL;
    DECLARE @WK_CHARGE単価13        DECIMAL(12, 0) =NULL;
    DECLARE @WK_CHARGECD14          nvarchar(4) =NULL;
    DECLARE @WK_CHARGE通貨単位CD14  nvarchar(4) =NULL;
    DECLARE @WK_CHARGE単位CD14      nvarchar(4) =NULL;
    DECLARE @WK_CHARGE単価14        DECIMAL(12, 0) =NULL;
    DECLARE @WK_CHARGECD15          nvarchar(4) =NULL;
    DECLARE @WK_CHARGE通貨単位CD15  nvarchar(4) =NULL;
    DECLARE @WK_CHARGE単位CD15      nvarchar(4) =NULL;
    DECLARE @WK_CHARGE単価15        DECIMAL(12, 0) =NULL;
    DECLARE @WK_CHARGECD16          nvarchar(4) =NULL;
    DECLARE @WK_CHARGE通貨単位CD16  nvarchar(4) =NULL;
    DECLARE @WK_CHARGE単位CD16      nvarchar(4) =NULL;
    DECLARE @WK_CHARGE単価16        DECIMAL(12, 0) =NULL;
    DECLARE @WK_CHARGECD17          nvarchar(4) =NULL;
    DECLARE @WK_CHARGE通貨単位CD17  nvarchar(4) =NULL;
    DECLARE @WK_CHARGE単位CD17      nvarchar(4) =NULL;
    DECLARE @WK_CHARGE単価17        DECIMAL(12, 0) =NULL;
    DECLARE @WK_CHARGECD18          nvarchar(4) =NULL;
    DECLARE @WK_CHARGE通貨単位CD18  nvarchar(4) =NULL;
    DECLARE @WK_CHARGE単位CD18      nvarchar(4) =NULL;
    DECLARE @WK_CHARGE単価18        DECIMAL(12, 0) =NULL;
    DECLARE @WK_CHARGECD19          nvarchar(4) =NULL;
    DECLARE @WK_CHARGE通貨単位CD19  nvarchar(4) =NULL;
    DECLARE @WK_CHARGE単位CD19      nvarchar(4) =NULL;
    DECLARE @WK_CHARGE単価19        DECIMAL(12, 0) =NULL;
    DECLARE @WK_CHARGECD20          nvarchar(4) =NULL;
    DECLARE @WK_CHARGE通貨単位CD20  nvarchar(4) =NULL;
    DECLARE @WK_CHARGE単位CD20      nvarchar(4) =NULL;
    DECLARE @WK_CHARGE単価20        DECIMAL(12, 0) =NULL;

	--売価更新処理を追加 2025/11/27 Totec-S
	DECLARE @WK_売価_CHARGE単価01   DECIMAL(12, 0) =NULL;
	DECLARE @WK_売価_CHARGE単価02   DECIMAL(12, 0) =NULL;
	DECLARE @WK_売価_CHARGE単価03   DECIMAL(12, 0) =NULL;
	DECLARE @WK_売価_CHARGE単価04   DECIMAL(12, 0) =NULL;
	DECLARE @WK_売価_CHARGE単価05   DECIMAL(12, 0) =NULL;
	DECLARE @WK_売価_CHARGE単価06   DECIMAL(12, 0) =NULL;
	DECLARE @WK_売価_CHARGE単価07   DECIMAL(12, 0) =NULL;
	DECLARE @WK_売価_CHARGE単価08   DECIMAL(12, 0) =NULL;
	DECLARE @WK_売価_CHARGE単価09   DECIMAL(12, 0) =NULL;
	DECLARE @WK_売価_CHARGE単価10   DECIMAL(12, 0) =NULL;
	DECLARE @WK_売価_CHARGE単価11   DECIMAL(12, 0) =NULL;
	DECLARE @WK_売価_CHARGE単価12   DECIMAL(12, 0) =NULL;
	DECLARE @WK_売価_CHARGE単価13   DECIMAL(12, 0) =NULL;
	DECLARE @WK_売価_CHARGE単価14   DECIMAL(12, 0) =NULL;
	DECLARE @WK_売価_CHARGE単価15   DECIMAL(12, 0) =NULL;
	DECLARE @WK_売価_CHARGE単価16   DECIMAL(12, 0) =NULL;
	DECLARE @WK_売価_CHARGE単価17   DECIMAL(12, 0) =NULL;
	DECLARE @WK_売価_CHARGE単価18   DECIMAL(12, 0) =NULL;
	DECLARE @WK_売価_CHARGE単価19   DECIMAL(12, 0) =NULL;
	DECLARE @WK_売価_CHARGE単価20   DECIMAL(12, 0) =NULL;
	DECLARE @WK_売価_GRI単価        DECIMAL(12, 0) =NULL;
	DECLARE @WK_売価_BASEFREIGHT単価  DECIMAL(12, 0) =NULL;
	--売価更新処理を追加 2025/11/27 Totec-E

    -- 1行前の情報格納用変数
	
    DECLARE @BF_WK_管理NO    nvarchar(36) =NULL;
    DECLARE @BF_使用ユーザ   nvarchar(500) =NULL;
    DECLARE @BF_仕入売価     nvarchar(5) =NULL;
    DECLARE @BF_管理NO    nvarchar(36) =NULL;
    DECLARE @BF_担当者CD     nvarchar(30) =NULL;
    DECLARE @BF_処理区分     nvarchar(1) =NULL;
    DECLARE @BF_成約NO       nvarchar(12) =NULL;
    DECLARE @BF_成約NO枝番   nvarchar(4) =NULL;
    DECLARE @BF_成約NO行番   nvarchar(2) =NULL;
    DECLARE @BF_貨物区分     nvarchar(1) =NULL;
    DECLARE @BF_契約顧客区分 nvarchar(1) =NULL;
    DECLARE @BF_請求先CD     nvarchar(9) =NULL;
    DECLARE @BF_成約先状況1  nvarchar(50) =NULL;
    DECLARE @BF_成約先状況2  nvarchar(50) =NULL;
    DECLARE @BF_成約先状況3  nvarchar(50) =NULL;
    DECLARE @BF_成約先状況4  nvarchar(50) =NULL;
    DECLARE @BF_成約先状況5  nvarchar(50) =NULL;
    DECLARE @BF_成約先状況6  nvarchar(50) =NULL;
    DECLARE @BF_作業形態CD   nvarchar(4) =NULL;
    DECLARE @BF_荷主CD       nvarchar(10) =NULL;
    DECLARE @BF_契約期間開始日 DATE =NULL;
    DECLARE @BF_契約期間終了日 DATE =NULL;
    DECLARE @BF_発地CD         nvarchar(5) =NULL;
    DECLARE @BF_船社CD         nvarchar(3) =NULL;
    DECLARE @BF_ルートCD       nvarchar(5) =NULL;
    DECLARE @BF_着地CD         nvarchar(5) =NULL;
/* PPCC表示 20241114 H.Kuriyama-S */
    DECLARE @BF_Freight区分    nvarchar(2) =NULL;
/* PPCC表示 20241114 H.Kuriyama-E */
    DECLARE @BF_請求項目CD     nvarchar(4) =NULL;
    DECLARE @BF_請求項目通貨CD nvarchar(4) =NULL;
    DECLARE @BF_請求項目単位CD nvarchar(4) =NULL;
    DECLARE @BF_請求項目単価   DECIMAL(12, 0) =NULL;
    DECLARE @BF_備考           nvarchar(100) =NULL;
    DECLARE @BF_運送形態CD     nvarchar(4) =NULL;
    DECLARE @BF_発地2CD        nvarchar(5) =NULL;
    DECLARE @BF_発地2住所      nvarchar(100) =NULL;
    DECLARE @BF_着地2CD        nvarchar(5) =NULL;
    DECLARE @BF_着地2住所      nvarchar(100) =NULL;

    DECLARE @BF_CHARGECD1      nvarchar(4) =NULL;
    DECLARE @BF_CHARGE通貨単位CD1 nvarchar(4) =NULL;
    DECLARE @BF_CHARGE単位CD1  nvarchar(4) =NULL;
    DECLARE @BF_CHARGE単価1    DECIMAL(12, 0) =NULL;
    DECLARE @BF_CHARGECD2      nvarchar(4) =NULL;
    DECLARE @BF_CHARGE通貨単位CD2 nvarchar(4) =NULL;
    DECLARE @BF_CHARGE単位CD2  nvarchar(4) =NULL;
    DECLARE @BF_CHARGE単価2    DECIMAL(12, 0) =NULL;
    DECLARE @BF_CHARGECD3      nvarchar(4) =NULL;
    DECLARE @BF_CHARGE通貨単位CD3   nvarchar(4) =NULL;
    DECLARE @BF_CHARGE単位CD3       nvarchar(4) =NULL;
    DECLARE @BF_CHARGE単価3         DECIMAL(12, 0) =NULL;
    DECLARE @BF_CHARGECD4           nvarchar(4) =NULL;
    DECLARE @BF_CHARGE通貨単位CD4   nvarchar(4) =NULL;
    DECLARE @BF_CHARGE単位CD4       nvarchar(4) =NULL;
    DECLARE @BF_CHARGE単価4         DECIMAL(12, 0) =NULL;
    DECLARE @BF_CHARGECD5           nvarchar(4) =NULL;
    DECLARE @BF_CHARGE通貨単位CD5   nvarchar(4) =NULL;
    DECLARE @BF_CHARGE単位CD5       nvarchar(4) =NULL;
    DECLARE @BF_CHARGE単価5         DECIMAL(12, 0) =NULL;
    DECLARE @BF_CHARGECD6           nvarchar(4) =NULL;
    DECLARE @BF_CHARGE通貨単位CD6   nvarchar(4) =NULL;
    DECLARE @BF_CHARGE単位CD6       nvarchar(4) =NULL;
    DECLARE @BF_CHARGE単価6         DECIMAL(12, 0) =NULL;
    DECLARE @BF_CHARGECD7           nvarchar(4) =NULL;
    DECLARE @BF_CHARGE通貨単位CD7   nvarchar(4) =NULL;
    DECLARE @BF_CHARGE単位CD7       nvarchar(4) =NULL;
    DECLARE @BF_CHARGE単価7         DECIMAL(12, 0) =NULL;
    DECLARE @BF_CHARGECD8           nvarchar(4) =NULL;
    DECLARE @BF_CHARGE通貨単位CD8   nvarchar(4) =NULL;
    DECLARE @BF_CHARGE単位CD8       nvarchar(4) =NULL;
    DECLARE @BF_CHARGE単価8         DECIMAL(12, 0) =NULL;
    DECLARE @BF_CHARGECD9           nvarchar(4) =NULL;
    DECLARE @BF_CHARGE通貨単位CD9   nvarchar(4) =NULL;
    DECLARE @BF_CHARGE単位CD9       nvarchar(4) =NULL;
    DECLARE @BF_CHARGE単価9         DECIMAL(12, 0) =NULL;
    DECLARE @BF_CHARGECD10          nvarchar(4) =NULL;
    DECLARE @BF_CHARGE通貨単位CD10  nvarchar(4) =NULL;
    DECLARE @BF_CHARGE単位CD10      nvarchar(4) =NULL;
    DECLARE @BF_CHARGE単価10        DECIMAL(12, 0) =NULL;
    DECLARE @BF_CHARGECD11          nvarchar(4) =NULL;
    DECLARE @BF_CHARGE通貨単位CD11  nvarchar(4) =NULL;
    DECLARE @BF_CHARGE単位CD11      nvarchar(4) =NULL;
    DECLARE @BF_CHARGE単価11        DECIMAL(12, 0) =NULL;
    DECLARE @BF_CHARGECD12          nvarchar(4) =NULL;
    DECLARE @BF_CHARGE通貨単位CD12  nvarchar(4) =NULL;
    DECLARE @BF_CHARGE単位CD12      nvarchar(4) =NULL;
    DECLARE @BF_CHARGE単価12        DECIMAL(12, 0) =NULL;
    DECLARE @BF_CHARGECD13          nvarchar(4) =NULL;
    DECLARE @BF_CHARGE通貨単位CD13  nvarchar(4) =NULL;
    DECLARE @BF_CHARGE単位CD13      nvarchar(4) =NULL;
    DECLARE @BF_CHARGE単価13        DECIMAL(12, 0) =NULL;
    DECLARE @BF_CHARGECD14          nvarchar(4) =NULL;
    DECLARE @BF_CHARGE通貨単位CD14  nvarchar(4) =NULL;
    DECLARE @BF_CHARGE単位CD14      nvarchar(4) =NULL;
    DECLARE @BF_CHARGE単価14        DECIMAL(12, 0) =NULL;
    DECLARE @BF_CHARGECD15          nvarchar(4) =NULL;
    DECLARE @BF_CHARGE通貨単位CD15  nvarchar(4) =NULL;
    DECLARE @BF_CHARGE単位CD15      nvarchar(4) =NULL;
    DECLARE @BF_CHARGE単価15        DECIMAL(12, 0) =NULL;
    DECLARE @BF_CHARGECD16          nvarchar(4) =NULL;
    DECLARE @BF_CHARGE通貨単位CD16  nvarchar(4) =NULL;
    DECLARE @BF_CHARGE単位CD16      nvarchar(4) =NULL;
    DECLARE @BF_CHARGE単価16        DECIMAL(12, 0) =NULL;
    DECLARE @BF_CHARGECD17          nvarchar(4) =NULL;
    DECLARE @BF_CHARGE通貨単位CD17  nvarchar(4) =NULL;
    DECLARE @BF_CHARGE単位CD17      nvarchar(4) =NULL;
    DECLARE @BF_CHARGE単価17        DECIMAL(12, 0) =NULL;
    DECLARE @BF_CHARGECD18          nvarchar(4) =NULL;
    DECLARE @BF_CHARGE通貨単位CD18  nvarchar(4) =NULL;
    DECLARE @BF_CHARGE単位CD18      nvarchar(4) =NULL;
    DECLARE @BF_CHARGE単価18        DECIMAL(12, 0) =NULL;
    DECLARE @BF_CHARGECD19          nvarchar(4) =NULL;
    DECLARE @BF_CHARGE通貨単位CD19  nvarchar(4) =NULL;
    DECLARE @BF_CHARGE単位CD19      nvarchar(4) =NULL;
    DECLARE @BF_CHARGE単価19        DECIMAL(12, 0) =NULL;
    DECLARE @BF_CHARGECD20          nvarchar(4) =NULL;
    DECLARE @BF_CHARGE通貨単位CD20  nvarchar(4) =NULL;
    DECLARE @BF_CHARGE単位CD20      nvarchar(4) =NULL;
    DECLARE @BF_CHARGE単価20        DECIMAL(12, 0) =NULL;
    DECLARE @BF_TTS通貨CD           nvarchar(4) =NULL;
    DECLARE @BF_TTS単価             DECIMAL(12, 0) =NULL;
    DECLARE @BF_BASEFREIGHT通貨CD   nvarchar(4) =NULL;
    DECLARE @BF_BASEFREIGHT単価     DECIMAL(12, 0) =NULL;
    DECLARE @BF_GRI通貨CD           nvarchar(4) =NULL;
    DECLARE @BF_GRI単価             DECIMAL(12, 0) =NULL;
    DECLARE @BF_FREETIME            nvarchar(10) =NULL;
    DECLARE @BF_FREETIME備考        nvarchar(100) =NULL;
    DECLARE @BF_合計概算            DECIMAL(12, 0) =NULL;
    DECLARE @BF_粗利                DECIMAL(12, 0) =NULL;
    DECLARE @BF_粗利率              DECIMAL(12, 0) =NULL;
    DECLARE @BF_サーチャージ改定日  DATE =NULL;
    DECLARE @BF_D_O_CHARGECD         nvarchar(4) =NULL;
    DECLARE @BF_D_O_CHARGE通貨単位CD nvarchar(4) =NULL;
    DECLARE @BF_D_O_CHARGE単位CD     nvarchar(4) =NULL;
    DECLARE @BF_D_O_CHARGE単価       DECIMAL(12, 0) =NULL;
    DECLARE @BF_連携状態FLG          nvarchar(1) =NULL;
    DECLARE @BF_並び順_契約期間開始日 DATE =NULL;
    DECLARE @BF_並び順_契約期間終了日 DATE =NULL;
    DECLARE @BF_並び順_発地CD         nvarchar(5) =NULL;
    DECLARE @BF_並び順_船社CD         nvarchar(3) =NULL;
    DECLARE @BF_並び順_ルートCD       nvarchar(5) =NULL;
    DECLARE @BF_並び順_着地CD         nvarchar(5) =NULL;
    DECLARE @BF_並び順_FREETIME       nvarchar(10) =NULL;
    DECLARE @BF_並び順_請求項目単位CD nvarchar(4) =NULL;
    DECLARE @BF_FAKフラグ             nvarchar(1) =NULL;
    DECLARE @BF_仕入請求先CD          nvarchar(9) =NULL;

	--売価更新処理を追加 2025/11/27 Totec-S
	DECLARE @BF_売価_CHARGE単価01        DECIMAL(12, 0) =NULL;
	DECLARE @BF_売価_CHARGE単価02        DECIMAL(12, 0) =NULL;
	DECLARE @BF_売価_CHARGE単価03        DECIMAL(12, 0) =NULL;
	DECLARE @BF_売価_CHARGE単価04        DECIMAL(12, 0) =NULL;
	DECLARE @BF_売価_CHARGE単価05        DECIMAL(12, 0) =NULL;
	DECLARE @BF_売価_CHARGE単価06        DECIMAL(12, 0) =NULL;
	DECLARE @BF_売価_CHARGE単価07        DECIMAL(12, 0) =NULL;
	DECLARE @BF_売価_CHARGE単価08        DECIMAL(12, 0) =NULL;
	DECLARE @BF_売価_CHARGE単価09        DECIMAL(12, 0) =NULL;
	DECLARE @BF_売価_CHARGE単価10        DECIMAL(12, 0) =NULL;
	DECLARE @BF_売価_CHARGE単価11        DECIMAL(12, 0) =NULL;
	DECLARE @BF_売価_CHARGE単価12        DECIMAL(12, 0) =NULL;
	DECLARE @BF_売価_CHARGE単価13        DECIMAL(12, 0) =NULL;
	DECLARE @BF_売価_CHARGE単価14        DECIMAL(12, 0) =NULL;
	DECLARE @BF_売価_CHARGE単価15        DECIMAL(12, 0) =NULL;
	DECLARE @BF_売価_CHARGE単価16        DECIMAL(12, 0) =NULL;
	DECLARE @BF_売価_CHARGE単価17        DECIMAL(12, 0) =NULL;
	DECLARE @BF_売価_CHARGE単価18        DECIMAL(12, 0) =NULL;
	DECLARE @BF_売価_CHARGE単価19        DECIMAL(12, 0) =NULL;
	DECLARE @BF_売価_CHARGE単価20        DECIMAL(12, 0) =NULL;
	DECLARE @売価_WKWK_管理NO NVARCHAR(36);
	SET @売価_WKWK_管理NO = @WKWK_管理NO;
	--売価更新処理を追加 2025/11/27 Totec-E

    -- カーソル宣言 
    DECLARE curWKWK CURSOR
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
/* PPCC表示 20241114 H.Kuriyama-S */
            ,Freight区分
/* PPCC表示 20241114 H.Kuriyama-E */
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

            ,CHARGECD
            ,CHARGE通貨単位CD
            ,CHARGE単位CD
            ,CHARGE単価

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
        FROM V_AIT_WKWK_見積明細情報縦 A
       WHERE WKWK_管理NO = @WKWK_管理NO 
    ORDER BY A.管理NO
            ,A.仕入売価
            ,A.SORT_KEY



    -- カーソルオープン
    OPEN curWKWK;
    -- 先頭レコード読み込み
    FETCH NEXT FROM curWKWK
      INTO @WKWK_WK_管理NO
          ,@WKWK_使用ユーザ
          ,@WKWK_仕入売価
          ,@WKWK_管理NO
          ,@WKWK_担当者CD
          ,@WKWK_処理区分
          ,@WKWK_成約NO
          ,@WKWK_成約NO枝番
          ,@WKWK_成約NO行番
          ,@WKWK_貨物区分
          ,@WKWK_契約顧客区分
          ,@WKWK_請求先CD
          ,@WKWK_成約先状況1
          ,@WKWK_成約先状況2
          ,@WKWK_成約先状況3
          ,@WKWK_成約先状況4
          ,@WKWK_成約先状況5
          ,@WKWK_成約先状況6
          ,@WKWK_作業形態CD
          ,@WKWK_荷主CD
          ,@WKWK_契約期間開始日
          ,@WKWK_契約期間終了日
          ,@WKWK_発地CD
          ,@WKWK_船社CD
          ,@WKWK_ルートCD
          ,@WKWK_着地CD
/* PPCC表示 20241114 H.Kuriyama-S */
          ,@WKWK_Freight区分
/* PPCC表示 20241114 H.Kuriyama-E */
          ,@WKWK_請求項目CD
          ,@WKWK_請求項目通貨CD
          ,@WKWK_請求項目単位CD
          ,@WKWK_請求項目単価
          ,@WKWK_備考
          ,@WKWK_運送形態CD
          ,@WKWK_発地2CD
          ,@WKWK_発地2住所
          ,@WKWK_着地2CD
          ,@WKWK_着地2住所

          ,@WKWK_CHARGECD
          ,@WKWK_CHARGE通貨単位CD
          ,@WKWK_CHARGE単位CD
          ,@WKWK_CHARGE単価

          ,@WKWK_TTS通貨CD
          ,@WKWK_TTS単価
          ,@WKWK_BASEFREIGHT通貨CD
          ,@WKWK_BASEFREIGHT単価
          ,@WKWK_GRI通貨CD
          ,@WKWK_GRI単価
          ,@WKWK_FREETIME
          ,@WKWK_FREETIME備考
          ,@WKWK_合計概算
          ,@WKWK_粗利
          ,@WKWK_粗利率
          ,@WKWK_サーチャージ改定日
          ,@WKWK_D_O_CHARGECD
          ,@WKWK_D_O_CHARGE通貨単位CD
          ,@WKWK_D_O_CHARGE単位CD
          ,@WKWK_D_O_CHARGE単価
          ,@WKWK_連携状態FLG
          ,@WKWK_並び順_契約期間開始日
          ,@WKWK_並び順_契約期間終了日
          ,@WKWK_並び順_発地CD
          ,@WKWK_並び順_船社CD
          ,@WKWK_並び順_ルートCD
          ,@WKWK_並び順_着地CD
          ,@WKWK_並び順_FREETIME
          ,@WKWK_並び順_請求項目単位CD
          ,@WKWK_FAKフラグ
          ,@WKWK_仕入請求先CD


    WHILE @@FETCH_STATUS = 0
    BEGIN

      --tempから列番号取得
       SELECT @TEMP_NO = NO
         FROM #TEMP_CHARGECD_RETSU
        WHERE SurchargeCD = @WKWK_CHARGECD;

       IF @TEMP_NO=1
         BEGIN
            SET @WK_CHARGECD1          = @WKWK_CHARGECD
            SET @WK_CHARGE通貨単位CD1 = @WKWK_CHARGE通貨単位CD
            SET @WK_CHARGE単位CD1     = @WKWK_CHARGE単位CD
            SET @WK_CHARGE単価1        = @WKWK_CHARGE単価
			--売価更新処理を追加 2025/11/27 Totec-S
			SET @WK_売価_CHARGE単価01 = NULL;
			SELECT @WK_売価_CHARGE単価01     = CAST(単価 AS DECIMAL(12,0)) 
			  FROM @TankaItems 
			 WHERE WKWK_管理NO = @売価_WKWK_管理NO
			   AND WK_管理NO = @WKWK_WK_管理NO 
			   AND 管理NO = @WKWK_管理NO
			   AND 仕入売価 = @WKWK_仕入売価
			   AND CD = @WKWK_CHARGECD
			--売価更新処理を追加 2025/11/27 Totec-E
         END

       IF @TEMP_NO=2
         BEGIN
            SET @WK_CHARGECD2          = @WKWK_CHARGECD
            SET @WK_CHARGE通貨単位CD2 = @WKWK_CHARGE通貨単位CD
            SET @WK_CHARGE単位CD2     = @WKWK_CHARGE単位CD
            SET @WK_CHARGE単価2        = @WKWK_CHARGE単価
			--売価更新処理を追加 2025/11/27 Totec-S
			SET @WK_売価_CHARGE単価02 = NULL;
			SELECT @WK_売価_CHARGE単価02     = CAST(単価 AS DECIMAL(12,0)) 
			  FROM @TankaItems 
			 WHERE WKWK_管理NO = @売価_WKWK_管理NO
			   AND WK_管理NO = @WKWK_WK_管理NO 
			   AND 管理NO = @WKWK_管理NO
			   AND 仕入売価 = @WKWK_仕入売価
			   AND CD = @WKWK_CHARGECD
			--売価更新処理を追加 2025/11/27 Totec-E
         END

       IF @TEMP_NO=3
         BEGIN
            SET @WK_CHARGECD3          = @WKWK_CHARGECD
            SET @WK_CHARGE通貨単位CD3 = @WKWK_CHARGE通貨単位CD
            SET @WK_CHARGE単位CD3     = @WKWK_CHARGE単位CD
            SET @WK_CHARGE単価3        = @WKWK_CHARGE単価
			SET @WK_売価_CHARGE単価03 = NULL;
			--売価更新処理を追加 2025/11/27 Totec-S
			SELECT @WK_売価_CHARGE単価03     = CAST(単価 AS DECIMAL(12,0)) 
			  FROM @TankaItems 
			 WHERE WKWK_管理NO = @売価_WKWK_管理NO
			   AND WK_管理NO = @WKWK_WK_管理NO 
			   AND 管理NO = @WKWK_管理NO
			   AND 仕入売価 = @WKWK_仕入売価
			   AND CD = @WKWK_CHARGECD
			--売価更新処理を追加 2025/11/27 Totec-E
         END

       IF @TEMP_NO=4
         BEGIN
            SET @WK_CHARGECD4          = @WKWK_CHARGECD
            SET @WK_CHARGE通貨単位CD4 = @WKWK_CHARGE通貨単位CD
            SET @WK_CHARGE単位CD4     = @WKWK_CHARGE単位CD
            SET @WK_CHARGE単価4        = @WKWK_CHARGE単価
			--売価更新処理を追加 2025/11/27 Totec-S
			SET @WK_売価_CHARGE単価04 = NULL;
			SELECT @WK_売価_CHARGE単価04     = CAST(単価 AS DECIMAL(12,0)) 
			  FROM @TankaItems 
			 WHERE WKWK_管理NO = @売価_WKWK_管理NO
			   AND WK_管理NO = @WKWK_WK_管理NO 
			   AND 管理NO = @WKWK_管理NO
			   AND 仕入売価 = @WKWK_仕入売価
			   AND CD = @WKWK_CHARGECD
			--売価更新処理を追加 2025/11/27 Totec-E
         END

       IF @TEMP_NO=5
         BEGIN
            SET @WK_CHARGECD5          = @WKWK_CHARGECD
            SET @WK_CHARGE通貨単位CD5 = @WKWK_CHARGE通貨単位CD
            SET @WK_CHARGE単位CD5     = @WKWK_CHARGE単位CD
            SET @WK_CHARGE単価5        = @WKWK_CHARGE単価
			--売価更新処理を追加 2025/11/27 Totec-S
			SET @WK_売価_CHARGE単価05 = NULL;
			SELECT @WK_売価_CHARGE単価05     = CAST(単価 AS DECIMAL(12,0)) 
			  FROM @TankaItems 
			 WHERE WKWK_管理NO = @売価_WKWK_管理NO
			   AND WK_管理NO = @WKWK_WK_管理NO 
			   AND 管理NO = @WKWK_管理NO
			   AND 仕入売価 = @WKWK_仕入売価
			   AND CD = @WKWK_CHARGECD
			--売価更新処理を追加 2025/11/27 Totec-E
         END

       IF @TEMP_NO=6
         BEGIN
            SET @WK_CHARGECD6          = @WKWK_CHARGECD
            SET @WK_CHARGE通貨単位CD6 = @WKWK_CHARGE通貨単位CD
            SET @WK_CHARGE単位CD6     = @WKWK_CHARGE単位CD
            SET @WK_CHARGE単価6        = @WKWK_CHARGE単価
			--売価更新処理を追加 2025/11/27 Totec-S
			SET @WK_売価_CHARGE単価06 = NULL;
			SELECT @WK_売価_CHARGE単価06     = CAST(単価 AS DECIMAL(12,0)) 
			  FROM @TankaItems 
			 WHERE WKWK_管理NO = @売価_WKWK_管理NO
			   AND WK_管理NO = @WKWK_WK_管理NO 
			   AND 管理NO = @WKWK_管理NO
			   AND 仕入売価 = @WKWK_仕入売価
			   AND CD = @WKWK_CHARGECD
			--売価更新処理を追加 2025/11/27 Totec-E
         END

       IF @TEMP_NO=7
         BEGIN
            SET @WK_CHARGECD7          = @WKWK_CHARGECD
            SET @WK_CHARGE通貨単位CD7 = @WKWK_CHARGE通貨単位CD
            SET @WK_CHARGE単位CD7     = @WKWK_CHARGE単位CD
            SET @WK_CHARGE単価7        = @WKWK_CHARGE単価
			--売価更新処理を追加 2025/11/27 Totec-S
			SET @WK_売価_CHARGE単価07 = NULL;
			SELECT @WK_売価_CHARGE単価07     = CAST(単価 AS DECIMAL(12,0)) 
			  FROM @TankaItems 
			 WHERE WKWK_管理NO = @売価_WKWK_管理NO
			   AND WK_管理NO = @WKWK_WK_管理NO 
			   AND 管理NO = @WKWK_管理NO
			   AND 仕入売価 = @WKWK_仕入売価
			   AND CD = @WKWK_CHARGECD
			--売価更新処理を追加 2025/11/27 Totec-E
         END

       IF @TEMP_NO=8
         BEGIN
            SET @WK_CHARGECD8          = @WKWK_CHARGECD
            SET @WK_CHARGE通貨単位CD8 = @WKWK_CHARGE通貨単位CD
            SET @WK_CHARGE単位CD8     = @WKWK_CHARGE単位CD
            SET @WK_CHARGE単価8        = @WKWK_CHARGE単価
			--売価更新処理を追加 2025/11/27 Totec-S
			SET @WK_売価_CHARGE単価08 = NULL;
			SELECT @WK_売価_CHARGE単価08     = CAST(単価 AS DECIMAL(12,0)) 
			  FROM @TankaItems 
			 WHERE WKWK_管理NO = @売価_WKWK_管理NO
			   AND WK_管理NO = @WKWK_WK_管理NO 
			   AND 管理NO = @WKWK_管理NO
			   AND 仕入売価 = @WKWK_仕入売価
			   AND CD = @WKWK_CHARGECD
			--売価更新処理を追加 2025/11/27 Totec-E
         END

       IF @TEMP_NO=9
         BEGIN
            SET @WK_CHARGECD9          = @WKWK_CHARGECD
            SET @WK_CHARGE通貨単位CD9 = @WKWK_CHARGE通貨単位CD
            SET @WK_CHARGE単位CD9     = @WKWK_CHARGE単位CD
            SET @WK_CHARGE単価9        = @WKWK_CHARGE単価
			--売価更新処理を追加 2025/11/27 Totec-S
			SET @WK_売価_CHARGE単価09 = NULL;
			SELECT @WK_売価_CHARGE単価09     = CAST(単価 AS DECIMAL(12,0)) 
			  FROM @TankaItems 
			 WHERE WKWK_管理NO = @売価_WKWK_管理NO
			   AND WK_管理NO = @WKWK_WK_管理NO 
			   AND 管理NO = @WKWK_管理NO
			   AND 仕入売価 = @WKWK_仕入売価
			   AND CD = @WKWK_CHARGECD
			--売価更新処理を追加 2025/11/27 Totec-E
         END

       IF @TEMP_NO=10
         BEGIN
            SET @WK_CHARGECD10          = @WKWK_CHARGECD
            SET @WK_CHARGE通貨単位CD10 = @WKWK_CHARGE通貨単位CD
            SET @WK_CHARGE単位CD10     = @WKWK_CHARGE単位CD
            SET @WK_CHARGE単価10        = @WKWK_CHARGE単価
			--売価更新処理を追加 2025/11/27 Totec-S
			SET @WK_売価_CHARGE単価10 = NULL;
			SELECT @WK_売価_CHARGE単価10     = CAST(単価 AS DECIMAL(12,0)) 
			  FROM @TankaItems 
			 WHERE WKWK_管理NO = @売価_WKWK_管理NO
			   AND WK_管理NO = @WKWK_WK_管理NO 
			   AND 管理NO = @WKWK_管理NO
			   AND 仕入売価 = @WKWK_仕入売価
			   AND CD = @WKWK_CHARGECD
			--売価更新処理を追加 2025/11/27 Totec-E
         END

       IF @TEMP_NO=11
         BEGIN
            SET @WK_CHARGECD11          = @WKWK_CHARGECD
            SET @WK_CHARGE通貨単位CD11 = @WKWK_CHARGE通貨単位CD
            SET @WK_CHARGE単位CD11     = @WKWK_CHARGE単位CD
            SET @WK_CHARGE単価11        = @WKWK_CHARGE単価
			--売価更新処理を追加 2025/11/27 Totec-S
			SET @WK_売価_CHARGE単価11 = NULL;
			SELECT @WK_売価_CHARGE単価11     = CAST(単価 AS DECIMAL(12,0)) 
			  FROM @TankaItems 
			 WHERE WKWK_管理NO = @売価_WKWK_管理NO
			   AND WK_管理NO = @WKWK_WK_管理NO 
			   AND 管理NO = @WKWK_管理NO
			   AND 仕入売価 = @WKWK_仕入売価
			   AND CD = @WKWK_CHARGECD
			--売価更新処理を追加 2025/11/27 Totec-E
         END

       IF @TEMP_NO=12
         BEGIN
            SET @WK_CHARGECD12          = @WKWK_CHARGECD
            SET @WK_CHARGE通貨単位CD12 = @WKWK_CHARGE通貨単位CD
            SET @WK_CHARGE単位CD12     = @WKWK_CHARGE単位CD
            SET @WK_CHARGE単価12        = @WKWK_CHARGE単価
			--売価更新処理を追加 2025/11/27 Totec-S
			SET @WK_売価_CHARGE単価12 = NULL;
			SELECT @WK_売価_CHARGE単価12     = CAST(単価 AS DECIMAL(12,0)) 
			  FROM @TankaItems 
			 WHERE WKWK_管理NO = @売価_WKWK_管理NO
			   AND WK_管理NO = @WKWK_WK_管理NO 
			   AND 管理NO = @WKWK_管理NO
			   AND 仕入売価 = @WKWK_仕入売価
			   AND CD = @WKWK_CHARGECD
			--売価更新処理を追加 2025/11/27 Totec-E
         END

       IF @TEMP_NO=13
         BEGIN
            SET @WK_CHARGECD13          = @WKWK_CHARGECD
            SET @WK_CHARGE通貨単位CD13 = @WKWK_CHARGE通貨単位CD
            SET @WK_CHARGE単位CD13     = @WKWK_CHARGE単位CD
            SET @WK_CHARGE単価13        = @WKWK_CHARGE単価
			--売価更新処理を追加 2025/11/27 Totec-S
			SET @WK_売価_CHARGE単価13 = NULL;
			SELECT @WK_売価_CHARGE単価13     = CAST(単価 AS DECIMAL(12,0)) 
			  FROM @TankaItems 
			 WHERE WKWK_管理NO = @売価_WKWK_管理NO
			   AND WK_管理NO = @WKWK_WK_管理NO 
			   AND 管理NO = @WKWK_管理NO
			   AND 仕入売価 = @WKWK_仕入売価
			   AND CD = @WKWK_CHARGECD
			--売価更新処理を追加 2025/11/27 Totec-E
         END

       IF @TEMP_NO=14
         BEGIN
            SET @WK_CHARGECD14          = @WKWK_CHARGECD
            SET @WK_CHARGE通貨単位CD14 = @WKWK_CHARGE通貨単位CD
            SET @WK_CHARGE単位CD14     = @WKWK_CHARGE単位CD
            SET @WK_CHARGE単価14        = @WKWK_CHARGE単価
			--売価更新処理を追加 2025/11/27 Totec-S
			SET @WK_売価_CHARGE単価14 = NULL;
			SELECT @WK_売価_CHARGE単価14     = CAST(単価 AS DECIMAL(12,0)) 
			  FROM @TankaItems 
			 WHERE WKWK_管理NO = @売価_WKWK_管理NO
			   AND WK_管理NO = @WKWK_WK_管理NO 
			   AND 管理NO = @WKWK_管理NO
			   AND 仕入売価 = @WKWK_仕入売価
			   AND CD = @WKWK_CHARGECD
			--売価更新処理を追加 2025/11/27 Totec-E
         END

       IF @TEMP_NO=15
         BEGIN
            SET @WK_CHARGECD15          = @WKWK_CHARGECD
            SET @WK_CHARGE通貨単位CD15 = @WKWK_CHARGE通貨単位CD
            SET @WK_CHARGE単位CD15     = @WKWK_CHARGE単位CD
            SET @WK_CHARGE単価15        = @WKWK_CHARGE単価
			--売価更新処理を追加 2025/11/27 Totec-S
			SET @WK_売価_CHARGE単価15 = NULL;
			SELECT @WK_売価_CHARGE単価15     = CAST(単価 AS DECIMAL(12,0)) 
			  FROM @TankaItems 
			 WHERE WKWK_管理NO = @売価_WKWK_管理NO
			   AND WK_管理NO = @WKWK_WK_管理NO 
			   AND 管理NO = @WKWK_管理NO
			   AND 仕入売価 = @WKWK_仕入売価
			   AND CD = @WKWK_CHARGECD
			--売価更新処理を追加 2025/11/27 Totec-E
         END

       IF @TEMP_NO=16
         BEGIN
            SET @WK_CHARGECD16          = @WKWK_CHARGECD
            SET @WK_CHARGE通貨単位CD16 = @WKWK_CHARGE通貨単位CD
            SET @WK_CHARGE単位CD16     = @WKWK_CHARGE単位CD
            SET @WK_CHARGE単価16        = @WKWK_CHARGE単価
			--売価更新処理を追加 2025/11/27 Totec-S
			SET @WK_売価_CHARGE単価16 = NULL;
			SELECT @WK_売価_CHARGE単価16     = CAST(単価 AS DECIMAL(12,0)) 
			  FROM @TankaItems 
			 WHERE WKWK_管理NO = @売価_WKWK_管理NO
			   AND WK_管理NO = @WKWK_WK_管理NO 
			   AND 管理NO = @WKWK_管理NO
			   AND 仕入売価 = @WKWK_仕入売価
			   AND CD = @WKWK_CHARGECD
			--売価更新処理を追加 2025/11/27 Totec-E
         END

       IF @TEMP_NO=17
         BEGIN
            SET @WK_CHARGECD17          = @WKWK_CHARGECD
            SET @WK_CHARGE通貨単位CD17 = @WKWK_CHARGE通貨単位CD
            SET @WK_CHARGE単位CD17     = @WKWK_CHARGE単位CD
            SET @WK_CHARGE単価17        = @WKWK_CHARGE単価
			--売価更新処理を追加 2025/11/27 Totec-S
			SET @WK_売価_CHARGE単価17 = NULL;
			SELECT @WK_売価_CHARGE単価17     = CAST(単価 AS DECIMAL(12,0)) 
			  FROM @TankaItems 
			 WHERE WKWK_管理NO = @売価_WKWK_管理NO
			   AND WK_管理NO = @WKWK_WK_管理NO 
			   AND 管理NO = @WKWK_管理NO
			   AND 仕入売価 = @WKWK_仕入売価
			   AND CD = @WKWK_CHARGECD
			--売価更新処理を追加 2025/11/27 Totec-E
         END

       IF @TEMP_NO=18
         BEGIN
            SET @WK_CHARGECD18          = @WKWK_CHARGECD
            SET @WK_CHARGE通貨単位CD18 = @WKWK_CHARGE通貨単位CD
            SET @WK_CHARGE単位CD18     = @WKWK_CHARGE単位CD
            SET @WK_CHARGE単価18        = @WKWK_CHARGE単価
			--売価更新処理を追加 2025/11/27 Totec-S
			SET @WK_売価_CHARGE単価18 = NULL;
			SELECT @WK_売価_CHARGE単価18     = CAST(単価 AS DECIMAL(12,0)) 
			  FROM @TankaItems 
			 WHERE WKWK_管理NO = @売価_WKWK_管理NO
			   AND WK_管理NO = @WKWK_WK_管理NO 
			   AND 管理NO = @WKWK_管理NO
			   AND 仕入売価 = @WKWK_仕入売価
			   AND CD = @WKWK_CHARGECD
			--売価更新処理を追加 2025/11/27 Totec-E
         END

       IF @TEMP_NO=19
         BEGIN
            SET @WK_CHARGECD19          = @WKWK_CHARGECD
            SET @WK_CHARGE通貨単位CD19 = @WKWK_CHARGE通貨単位CD
            SET @WK_CHARGE単位CD19     = @WKWK_CHARGE単位CD
            SET @WK_CHARGE単価19        = @WKWK_CHARGE単価
			--売価更新処理を追加 2025/11/27 Totec-S
			SET @WK_売価_CHARGE単価19 = NULL;
			SELECT @WK_売価_CHARGE単価19     = CAST(単価 AS DECIMAL(12,0)) 
			  FROM @TankaItems 
			 WHERE WKWK_管理NO = @売価_WKWK_管理NO
			   AND WK_管理NO = @WKWK_WK_管理NO 
			   AND 管理NO = @WKWK_管理NO
			   AND 仕入売価 = @WKWK_仕入売価
			   AND CD = @WKWK_CHARGECD
			--売価更新処理を追加 2025/11/27 Totec-E
         END

       IF @TEMP_NO=20
         BEGIN
            SET @WK_CHARGECD20          = @WKWK_CHARGECD
            SET @WK_CHARGE通貨単位CD20  = @WKWK_CHARGE通貨単位CD
            SET @WK_CHARGE単位CD20      = @WKWK_CHARGE単位CD
            SET @WK_CHARGE単価20        = @WKWK_CHARGE単価
			--売価更新処理を追加 2025/11/27 Totec-S
			SET @WK_売価_CHARGE単価20 = NULL;
			SELECT @WK_売価_CHARGE単価20     = CAST(単価 AS DECIMAL(12,0)) 
			  FROM @TankaItems 
			 WHERE WKWK_管理NO = @売価_WKWK_管理NO
			   AND WK_管理NO = @WKWK_WK_管理NO 
			   AND 管理NO = @WKWK_管理NO
			   AND 仕入売価 = @WKWK_仕入売価
			   AND CD = @WKWK_CHARGECD
			--売価更新処理を追加 2025/11/27 Totec-E
         END

    --管理NOか仕入売価が変更となったらWK_見積明細に書き込む
    IF (@BF_管理NO <> @WKWK_管理NO  OR @BF_仕入売価 <> @WKWK_仕入売価) AND @BF_管理NO IS NOT NULL-- 初回は除く
      BEGIN

		--売価更新処理を追加 2025/11/27 Totec-S
		SET @WK_売価_GRI単価 = NULL;
		SET @WK_売価_BASEFREIGHT単価 = NULL;
		SELECT @WK_売価_GRI単価     = CAST(単価 AS DECIMAL(12,0)) 
			FROM @TankaItems 
			WHERE WKWK_管理NO = @売価_WKWK_管理NO
			AND WK_管理NO = @BF_WK_管理NO
			AND 管理NO = @BF_管理NO
			AND 仕入売価 = @BF_仕入売価
			AND 項目名 = N'GRI'
		SELECT @WK_売価_BASEFREIGHT単価 = CAST(単価 AS DECIMAL(12,0)) 
			FROM @TankaItems 
			WHERE WKWK_管理NO = @売価_WKWK_管理NO
			AND WK_管理NO = @BF_WK_管理NO
			AND 管理NO = @BF_管理NO
			AND 仕入売価 = @BF_仕入売価
			AND 項目名 = N'BASEFREIGHT'
		--売価更新処理を追加 2025/11/27 Totec-E

        --★
        INSERT INTO WK_見積明細情報
          (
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
/* PPCC表示 20241114 H.Kuriyama-S */
          ,Freight区分
/* PPCC表示 20241114 H.Kuriyama-E */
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
          ,CrtDatetime
          ,CrtPgmID
          ,CrtUserID
          ,UpdDatetime
          ,UpdPgmID
          ,UpdUserID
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
          ) VALUES
          (
           @BF_WK_管理NO
          ,@BF_使用ユーザ
          ,@BF_仕入売価
          ,@BF_管理NO
          ,@BF_担当者CD
          ,@BF_処理区分
          ,@BF_成約NO
          ,@BF_成約NO枝番
          ,@BF_成約NO行番
          ,@BF_貨物区分
          ,@BF_契約顧客区分
          ,@BF_請求先CD
          ,@BF_成約先状況1
          ,@BF_成約先状況2
          ,@BF_成約先状況3
          ,@BF_成約先状況4
          ,@BF_成約先状況5
          ,@BF_成約先状況6
          ,@BF_作業形態CD
          ,@BF_荷主CD
          ,@BF_契約期間開始日
          ,@BF_契約期間終了日
          ,@BF_発地CD
          ,@BF_船社CD
          ,@BF_ルートCD
          ,@BF_着地CD
/* PPCC表示 20241114 H.Kuriyama-S */
          ,@BF_Freight区分
/* PPCC表示 20241114 H.Kuriyama-E */
          ,@BF_請求項目CD
          ,@BF_請求項目通貨CD
          ,@BF_請求項目単位CD
          ,@BF_請求項目単価
          ,@BF_備考
          ,@BF_運送形態CD
          ,@BF_発地2CD
          ,@BF_発地2住所
          ,@BF_着地2CD
          ,@BF_着地2住所        
          ,@BF_CHARGECD1
          ,@BF_CHARGE通貨単位CD1
          ,@BF_CHARGE単位CD1
          ,@BF_CHARGE単価1
          ,@BF_CHARGECD2
          ,@BF_CHARGE通貨単位CD2
          ,@BF_CHARGE単位CD2
          ,@BF_CHARGE単価2
          ,@BF_CHARGECD3
          ,@BF_CHARGE通貨単位CD3
          ,@BF_CHARGE単位CD3
          ,@BF_CHARGE単価3
          ,@BF_CHARGECD4
          ,@BF_CHARGE通貨単位CD4
          ,@BF_CHARGE単位CD4
          ,@BF_CHARGE単価4
          ,@BF_CHARGECD5
          ,@BF_CHARGE通貨単位CD5
          ,@BF_CHARGE単位CD5
          ,@BF_CHARGE単価5
          ,@BF_CHARGECD6
          ,@BF_CHARGE通貨単位CD6
          ,@BF_CHARGE単位CD6
          ,@BF_CHARGE単価6
          ,@BF_CHARGECD7
          ,@BF_CHARGE通貨単位CD7
          ,@BF_CHARGE単位CD7
          ,@BF_CHARGE単価7
          ,@BF_CHARGECD8
          ,@BF_CHARGE通貨単位CD8
          ,@BF_CHARGE単位CD8
          ,@BF_CHARGE単価8
          ,@BF_CHARGECD9
          ,@BF_CHARGE通貨単位CD9
          ,@BF_CHARGE単位CD9
          ,@BF_CHARGE単価9
          ,@BF_CHARGECD10
          ,@BF_CHARGE通貨単位CD10
          ,@BF_CHARGE単位CD10
          ,@BF_CHARGE単価10
          ,@BF_CHARGECD11
          ,@BF_CHARGE通貨単位CD11
          ,@BF_CHARGE単位CD11
          ,@BF_CHARGE単価11
          ,@BF_CHARGECD12
          ,@BF_CHARGE通貨単位CD12
          ,@BF_CHARGE単位CD12
          ,@BF_CHARGE単価12
          ,@BF_CHARGECD13
          ,@BF_CHARGE通貨単位CD13
          ,@BF_CHARGE単位CD13
          ,@BF_CHARGE単価13
          ,@BF_CHARGECD14
          ,@BF_CHARGE通貨単位CD14
          ,@BF_CHARGE単位CD14
          ,@BF_CHARGE単価14
          ,@BF_CHARGECD15
          ,@BF_CHARGE通貨単位CD15
          ,@BF_CHARGE単位CD15
          ,@BF_CHARGE単価15
          ,@BF_CHARGECD16
          ,@BF_CHARGE通貨単位CD16
          ,@BF_CHARGE単位CD16
          ,@BF_CHARGE単価16
          ,@BF_CHARGECD17
          ,@BF_CHARGE通貨単位CD17
          ,@BF_CHARGE単位CD17
          ,@BF_CHARGE単価17
          ,@BF_CHARGECD18
          ,@BF_CHARGE通貨単位CD18
          ,@BF_CHARGE単位CD18
          ,@BF_CHARGE単価18
          ,@BF_CHARGECD19
          ,@BF_CHARGE通貨単位CD19
          ,@BF_CHARGE単位CD19
          ,@BF_CHARGE単価19
          ,@BF_CHARGECD20
          ,@BF_CHARGE通貨単位CD20
          ,@BF_CHARGE単位CD20
          ,@BF_CHARGE単価20
          ,@BF_TTS通貨CD
          ,@BF_TTS単価
          ,@BF_BASEFREIGHT通貨CD
          ,@BF_BASEFREIGHT単価
          ,@BF_GRI通貨CD
          ,@BF_GRI単価
          ,@BF_FREETIME
          ,@BF_FREETIME備考
          ,@BF_合計概算
          ,@BF_粗利
          ,@BF_粗利率
          ,@BF_サーチャージ改定日
          ,@BF_D_O_CHARGECD
          ,@BF_D_O_CHARGE通貨単位CD
          ,@BF_D_O_CHARGE単位CD
          ,@BF_D_O_CHARGE単価
          ,@BF_連携状態FLG
          ,@BF_並び順_契約期間開始日
          ,@BF_並び順_契約期間終了日
          ,@BF_並び順_発地CD
          ,@BF_並び順_船社CD
          ,@BF_並び順_ルートCD
          ,@BF_並び順_着地CD
          ,@BF_並び順_FREETIME
          ,@BF_並び順_請求項目単位CD
          ,@BF_FAKフラグ
          ,@BF_仕入請求先CD
          ,GETDATE() -- CrtDatetime
          ,'WKWK_MITUMORI_DETAIL_CREATE'          -- CrtPgmID
          ,NULL          -- CrtUserID
          ,NULL          -- UpdDatetime
          ,NULL          -- UpdPgmID
          ,NULL          -- UpdUserID
		  --売価更新処理を追加 2025/11/27 Totec-S
          ,@BF_売価_CHARGE単価01
          ,@BF_売価_CHARGE単価02
          ,@BF_売価_CHARGE単価03
          ,@BF_売価_CHARGE単価04
          ,@BF_売価_CHARGE単価05
          ,@BF_売価_CHARGE単価06
          ,@BF_売価_CHARGE単価07
          ,@BF_売価_CHARGE単価08
          ,@BF_売価_CHARGE単価09
          ,@BF_売価_CHARGE単価10
          ,@BF_売価_CHARGE単価11
          ,@BF_売価_CHARGE単価12
          ,@BF_売価_CHARGE単価13
          ,@BF_売価_CHARGE単価14
          ,@BF_売価_CHARGE単価15
          ,@BF_売価_CHARGE単価16
          ,@BF_売価_CHARGE単価17
          ,@BF_売価_CHARGE単価18
          ,@BF_売価_CHARGE単価19
          ,@BF_売価_CHARGE単価20
          ,@WK_売価_GRI単価
          ,@WK_売価_BASEFREIGHT単価
		  --売価更新処理を追加 2025/11/27 Totec-E
          )

      END
      SET @BF_WK_管理NO           =  @WKWK_WK_管理NO
      SET @BF_使用ユーザ          =  @WKWK_使用ユーザ
      SET @BF_仕入売価            =  @WKWK_仕入売価
      SET @BF_管理NO              =  @WKWK_管理NO
      SET @BF_担当者CD            =  @WKWK_担当者CD
      SET @BF_処理区分            =  @WKWK_処理区分
      SET @BF_成約NO              =  @WKWK_成約NO
      SET @BF_成約NO枝番          =  @WKWK_成約NO枝番
      SET @BF_成約NO行番          =  @WKWK_成約NO行番
      SET @BF_貨物区分            =  @WKWK_貨物区分
      SET @BF_契約顧客区分        =  @WKWK_契約顧客区分
      SET @BF_請求先CD            =  @WKWK_請求先CD
      SET @BF_成約先状況1         =  @WKWK_成約先状況1
      SET @BF_成約先状況2         =  @WKWK_成約先状況2
      SET @BF_成約先状況3         =  @WKWK_成約先状況3
      SET @BF_成約先状況4         =  @WKWK_成約先状況4
      SET @BF_成約先状況5         =  @WKWK_成約先状況5
      SET @BF_成約先状況6         =  @WKWK_成約先状況6
      SET @BF_作業形態CD          =  @WKWK_作業形態CD
      SET @BF_荷主CD              =  @WKWK_荷主CD
      SET @BF_契約期間開始日      =  @WKWK_契約期間開始日
      SET @BF_契約期間終了日      =  @WKWK_契約期間終了日
      SET @BF_発地CD              =  @WKWK_発地CD
      SET @BF_船社CD              =  @WKWK_船社CD
      SET @BF_ルートCD            =  @WKWK_ルートCD
      SET @BF_着地CD              =  @WKWK_着地CD
/* PPCC表示 20241114 H.Kuriyama-S */
      SET @BF_Freight区分         =  @WKWK_Freight区分
/* PPCC表示 20241114 H.Kuriyama-E */
      SET @BF_請求項目CD          =  @WKWK_請求項目CD
      SET @BF_請求項目通貨CD      =  @WKWK_請求項目通貨CD
      SET @BF_請求項目単位CD      =  @WKWK_請求項目単位CD
      SET @BF_請求項目単価        =  @WKWK_請求項目単価
      SET @BF_備考                =  @WKWK_備考
      SET @BF_運送形態CD          =  @WKWK_運送形態CD
      SET @BF_発地2CD             =  @WKWK_発地2CD
      SET @BF_発地2住所           =  @WKWK_発地2住所
      SET @BF_着地2CD             =  @WKWK_着地2CD
      SET @BF_着地2住所           =  @WKWK_着地2住所

      SET @BF_CHARGECD1           = @WK_CHARGECD1           
      SET @BF_CHARGE通貨単位CD1   = @WK_CHARGE通貨単位CD1   
      SET @BF_CHARGE単位CD1       = @WK_CHARGE単位CD1       
      SET @BF_CHARGE単価1         = @WK_CHARGE単価1         
      SET @BF_CHARGECD2           = @WK_CHARGECD2           
      SET @BF_CHARGE通貨単位CD2   = @WK_CHARGE通貨単位CD2   
      SET @BF_CHARGE単位CD2       = @WK_CHARGE単位CD2       
      SET @BF_CHARGE単価2         = @WK_CHARGE単価2         
      SET @BF_CHARGECD3           = @WK_CHARGECD3           
      SET @BF_CHARGE通貨単位CD3   = @WK_CHARGE通貨単位CD3   
      SET @BF_CHARGE単位CD3       = @WK_CHARGE単位CD3       
      SET @BF_CHARGE単価3         = @WK_CHARGE単価3         
      SET @BF_CHARGECD4           = @WK_CHARGECD4           
      SET @BF_CHARGE通貨単位CD4   = @WK_CHARGE通貨単位CD4   
      SET @BF_CHARGE単位CD4       = @WK_CHARGE単位CD4       
      SET @BF_CHARGE単価4         = @WK_CHARGE単価4         
      SET @BF_CHARGECD5           = @WK_CHARGECD5           
      SET @BF_CHARGE通貨単位CD5   = @WK_CHARGE通貨単位CD5   
      SET @BF_CHARGE単位CD5       = @WK_CHARGE単位CD5       
      SET @BF_CHARGE単価5         = @WK_CHARGE単価5         
      SET @BF_CHARGECD6           = @WK_CHARGECD6           
      SET @BF_CHARGE通貨単位CD6   = @WK_CHARGE通貨単位CD6   
      SET @BF_CHARGE単位CD6       = @WK_CHARGE単位CD6       
      SET @BF_CHARGE単価6         = @WK_CHARGE単価6         
      SET @BF_CHARGECD7           = @WK_CHARGECD7           
      SET @BF_CHARGE通貨単位CD7   = @WK_CHARGE通貨単位CD7   
      SET @BF_CHARGE単位CD7       = @WK_CHARGE単位CD7       
      SET @BF_CHARGE単価7         = @WK_CHARGE単価7         
      SET @BF_CHARGECD8           = @WK_CHARGECD8           
      SET @BF_CHARGE通貨単位CD8   = @WK_CHARGE通貨単位CD8   
      SET @BF_CHARGE単位CD8       = @WK_CHARGE単位CD8       
      SET @BF_CHARGE単価8         = @WK_CHARGE単価8         
      SET @BF_CHARGECD9           = @WK_CHARGECD9           
      SET @BF_CHARGE通貨単位CD9   = @WK_CHARGE通貨単位CD9   
      SET @BF_CHARGE単位CD9       = @WK_CHARGE単位CD9       
      SET @BF_CHARGE単価9         = @WK_CHARGE単価9         
      SET @BF_CHARGECD10          = @WK_CHARGECD10          
      SET @BF_CHARGE通貨単位CD10  = @WK_CHARGE通貨単位CD10  
      SET @BF_CHARGE単位CD10      = @WK_CHARGE単位CD10      
      SET @BF_CHARGE単価10        = @WK_CHARGE単価10        
      SET @BF_CHARGECD11          = @WK_CHARGECD11          
      SET @BF_CHARGE通貨単位CD11  = @WK_CHARGE通貨単位CD11  
      SET @BF_CHARGE単位CD11      = @WK_CHARGE単位CD11      
      SET @BF_CHARGE単価11        = @WK_CHARGE単価11        
      SET @BF_CHARGECD12          = @WK_CHARGECD12          
      SET @BF_CHARGE通貨単位CD12  = @WK_CHARGE通貨単位CD12  
      SET @BF_CHARGE単位CD12      = @WK_CHARGE単位CD12      
      SET @BF_CHARGE単価12        = @WK_CHARGE単価12        
      SET @BF_CHARGECD13          = @WK_CHARGECD13          
      SET @BF_CHARGE通貨単位CD13  = @WK_CHARGE通貨単位CD13  
      SET @BF_CHARGE単位CD13      = @WK_CHARGE単位CD13      
      SET @BF_CHARGE単価13        = @WK_CHARGE単価13        
      SET @BF_CHARGECD14          = @WK_CHARGECD14          
      SET @BF_CHARGE通貨単位CD14  = @WK_CHARGE通貨単位CD14  
      SET @BF_CHARGE単位CD14      = @WK_CHARGE単位CD14      
      SET @BF_CHARGE単価14        = @WK_CHARGE単価14        
      SET @BF_CHARGECD15          = @WK_CHARGECD15          
      SET @BF_CHARGE通貨単位CD15  = @WK_CHARGE通貨単位CD15  
      SET @BF_CHARGE単位CD15      = @WK_CHARGE単位CD15      
      SET @BF_CHARGE単価15        = @WK_CHARGE単価15        
      SET @BF_CHARGECD16          = @WK_CHARGECD16          
      SET @BF_CHARGE通貨単位CD16  = @WK_CHARGE通貨単位CD16  
      SET @BF_CHARGE単位CD16      = @WK_CHARGE単位CD16      
      SET @BF_CHARGE単価16        = @WK_CHARGE単価16        
      SET @BF_CHARGECD17          = @WK_CHARGECD17          
      SET @BF_CHARGE通貨単位CD17  = @WK_CHARGE通貨単位CD17  
      SET @BF_CHARGE単位CD17      = @WK_CHARGE単位CD17      
      SET @BF_CHARGE単価17        = @WK_CHARGE単価17        
      SET @BF_CHARGECD18          = @WK_CHARGECD18          
      SET @BF_CHARGE通貨単位CD18  = @WK_CHARGE通貨単位CD18  
      SET @BF_CHARGE単位CD18      = @WK_CHARGE単位CD18      
      SET @BF_CHARGE単価18        = @WK_CHARGE単価18        
      SET @BF_CHARGECD19          = @WK_CHARGECD19          
      SET @BF_CHARGE通貨単位CD19  = @WK_CHARGE通貨単位CD19  
      SET @BF_CHARGE単位CD19      = @WK_CHARGE単位CD19      
      SET @BF_CHARGE単価19        = @WK_CHARGE単価19        
      SET @BF_CHARGECD20          = @WK_CHARGECD20          
      SET @BF_CHARGE通貨単位CD20  = @WK_CHARGE通貨単位CD20  
      SET @BF_CHARGE単位CD20      = @WK_CHARGE単位CD20      
      SET @BF_CHARGE単価20        = @WK_CHARGE単価20        

      SET @BF_TTS通貨CD             = @WKWK_TTS通貨CD
      SET @BF_TTS単価               = @WKWK_TTS単価
      SET @BF_BASEFREIGHT通貨CD     = @WKWK_BASEFREIGHT通貨CD
      SET @BF_BASEFREIGHT単価       = @WKWK_BASEFREIGHT単価
      SET @BF_GRI通貨CD             = @WKWK_GRI通貨CD
      SET @BF_GRI単価               = @WKWK_GRI単価
      SET @BF_FREETIME              = @WKWK_FREETIME
      SET @BF_FREETIME備考          = @WKWK_FREETIME備考
      SET @BF_合計概算              = @WKWK_合計概算
      SET @BF_粗利                  = @WKWK_粗利
      SET @BF_粗利率                = @WKWK_粗利率
      SET @BF_サーチャージ改定日    = @WKWK_サーチャージ改定日
      SET @BF_D_O_CHARGECD          = @WKWK_D_O_CHARGECD
      SET @BF_D_O_CHARGE通貨単位CD  = @WKWK_D_O_CHARGE通貨単位CD
      SET @BF_D_O_CHARGE単位CD      = @WKWK_D_O_CHARGE単位CD
      SET @BF_D_O_CHARGE単価        = @WKWK_D_O_CHARGE単価
      SET @BF_連携状態FLG           = @WKWK_連携状態FLG
      SET @BF_並び順_契約期間開始日 = @WKWK_並び順_契約期間開始日
      SET @BF_並び順_契約期間終了日 = @WKWK_並び順_契約期間終了日
      SET @BF_並び順_発地CD         = @WKWK_並び順_発地CD
      SET @BF_並び順_船社CD         = @WKWK_並び順_船社CD
      SET @BF_並び順_ルートCD       = @WKWK_並び順_ルートCD
      SET @BF_並び順_着地CD         = @WKWK_並び順_着地CD
      SET @BF_並び順_FREETIME       = @WKWK_並び順_FREETIME
      SET @BF_並び順_請求項目単位CD = @WKWK_並び順_請求項目単位CD
      SET @BF_FAKフラグ             = @WKWK_FAKフラグ
      SET @BF_仕入請求先CD          = @WKWK_仕入請求先CD

      --売価更新処理を追加 2025/11/27 Totec-S
      SET @BF_売価_CHARGE単価01       = @WK_売価_CHARGE単価01
      SET @BF_売価_CHARGE単価02       = @WK_売価_CHARGE単価02
      SET @BF_売価_CHARGE単価03       = @WK_売価_CHARGE単価03
      SET @BF_売価_CHARGE単価04       = @WK_売価_CHARGE単価04
      SET @BF_売価_CHARGE単価05       = @WK_売価_CHARGE単価05
      SET @BF_売価_CHARGE単価06       = @WK_売価_CHARGE単価06
      SET @BF_売価_CHARGE単価07       = @WK_売価_CHARGE単価07
      SET @BF_売価_CHARGE単価08       = @WK_売価_CHARGE単価08
      SET @BF_売価_CHARGE単価09       = @WK_売価_CHARGE単価09
      SET @BF_売価_CHARGE単価10       = @WK_売価_CHARGE単価10
      SET @BF_売価_CHARGE単価11       = @WK_売価_CHARGE単価11
      SET @BF_売価_CHARGE単価12       = @WK_売価_CHARGE単価12
      SET @BF_売価_CHARGE単価13       = @WK_売価_CHARGE単価13
      SET @BF_売価_CHARGE単価14       = @WK_売価_CHARGE単価14
      SET @BF_売価_CHARGE単価15       = @WK_売価_CHARGE単価15
      SET @BF_売価_CHARGE単価16       = @WK_売価_CHARGE単価16
      SET @BF_売価_CHARGE単価17       = @WK_売価_CHARGE単価17
      SET @BF_売価_CHARGE単価18       = @WK_売価_CHARGE単価18
      SET @BF_売価_CHARGE単価19       = @WK_売価_CHARGE単価19
      SET @BF_売価_CHARGE単価20       = @WK_売価_CHARGE単価20
	  --売価更新処理を追加 2025/11/27 Totec-E

      --次のレコードの読み込み
    FETCH NEXT FROM curWKWK
      INTO @WKWK_WK_管理NO
          ,@WKWK_使用ユーザ
          ,@WKWK_仕入売価
          ,@WKWK_管理NO
          ,@WKWK_担当者CD
          ,@WKWK_処理区分
          ,@WKWK_成約NO
          ,@WKWK_成約NO枝番
          ,@WKWK_成約NO行番
          ,@WKWK_貨物区分
          ,@WKWK_契約顧客区分
          ,@WKWK_請求先CD
          ,@WKWK_成約先状況1
          ,@WKWK_成約先状況2
          ,@WKWK_成約先状況3
          ,@WKWK_成約先状況4
          ,@WKWK_成約先状況5
          ,@WKWK_成約先状況6
          ,@WKWK_作業形態CD
          ,@WKWK_荷主CD
          ,@WKWK_契約期間開始日
          ,@WKWK_契約期間終了日
          ,@WKWK_発地CD
          ,@WKWK_船社CD
          ,@WKWK_ルートCD
          ,@WKWK_着地CD
/* PPCC表示 20241114 H.Kuriyama-S */
          ,@WKWK_Freight区分
/* PPCC表示 20241114 H.Kuriyama-E */          
          ,@WKWK_請求項目CD
          ,@WKWK_請求項目通貨CD
          ,@WKWK_請求項目単位CD
          ,@WKWK_請求項目単価
          ,@WKWK_備考
          ,@WKWK_運送形態CD
          ,@WKWK_発地2CD
          ,@WKWK_発地2住所
          ,@WKWK_着地2CD
          ,@WKWK_着地2住所

          ,@WKWK_CHARGECD
          ,@WKWK_CHARGE通貨単位CD
          ,@WKWK_CHARGE単位CD
          ,@WKWK_CHARGE単価

          ,@WKWK_TTS通貨CD
          ,@WKWK_TTS単価
          ,@WKWK_BASEFREIGHT通貨CD
          ,@WKWK_BASEFREIGHT単価
          ,@WKWK_GRI通貨CD
          ,@WKWK_GRI単価
          ,@WKWK_FREETIME
          ,@WKWK_FREETIME備考
          ,@WKWK_合計概算
          ,@WKWK_粗利
          ,@WKWK_粗利率
          ,@WKWK_サーチャージ改定日
          ,@WKWK_D_O_CHARGECD
          ,@WKWK_D_O_CHARGE通貨単位CD
          ,@WKWK_D_O_CHARGE単位CD
          ,@WKWK_D_O_CHARGE単価
          ,@WKWK_連携状態FLG
          ,@WKWK_並び順_契約期間開始日
          ,@WKWK_並び順_契約期間終了日
          ,@WKWK_並び順_発地CD
          ,@WKWK_並び順_船社CD
          ,@WKWK_並び順_ルートCD
          ,@WKWK_並び順_着地CD
          ,@WKWK_並び順_FREETIME
          ,@WKWK_並び順_請求項目単位CD
          ,@WKWK_FAKフラグ
          ,@WKWK_仕入請求先CD
    END;

	--売価更新処理を追加 2025/11/27 Totec-S
	SET @WK_売価_GRI単価 = NULL;
	SET @WK_売価_BASEFREIGHT単価 = NULL;
	SELECT @WK_売価_GRI単価     = CAST(単価 AS DECIMAL(12,0)) 
		FROM @TankaItems 
		WHERE WKWK_管理NO = @売価_WKWK_管理NO
		AND WK_管理NO = @WKWK_WK_管理NO
		AND 管理NO = @BF_管理NO
		AND 仕入売価 = @BF_仕入売価
		AND 項目名 = N'GRI'
	SELECT @WK_売価_BASEFREIGHT単価 = CAST(単価 AS DECIMAL(12,0)) 
		FROM @TankaItems 
		WHERE WKWK_管理NO = @売価_WKWK_管理NO
		AND WK_管理NO =@WKWK_WK_管理NO
		AND 管理NO = @BF_管理NO
		AND 仕入売価 = @BF_仕入売価
		AND 項目名 = N'BASEFREIGHT'
	--売価更新処理を追加 2025/11/27 Totec-E

    INSERT INTO WK_見積明細情報
      (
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
/* PPCC表示 20241114 H.Kuriyama-S */
      ,Freight区分
/* PPCC表示 20241114 H.Kuriyama-E */          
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
      ,CrtDatetime
      ,CrtPgmID
      ,CrtUserID
      ,UpdDatetime
      ,UpdPgmID
      ,UpdUserID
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
      ) VALUES
      (
       @WKWK_WK_管理NO
      ,@BF_使用ユーザ
      ,@BF_仕入売価
      ,@BF_管理NO
      ,@BF_担当者CD
      ,@BF_処理区分
      ,@BF_成約NO
      ,@BF_成約NO枝番
      ,@BF_成約NO行番
      ,@BF_貨物区分
      ,@BF_契約顧客区分
      ,@BF_請求先CD
      ,@BF_成約先状況1
      ,@BF_成約先状況2
      ,@BF_成約先状況3
      ,@BF_成約先状況4
      ,@BF_成約先状況5
      ,@BF_成約先状況6
      ,@BF_作業形態CD
      ,@BF_荷主CD
      ,@BF_契約期間開始日
      ,@BF_契約期間終了日
      ,@BF_発地CD
      ,@BF_船社CD
      ,@BF_ルートCD
      ,@BF_着地CD
/* PPCC表示 20241114 H.Kuriyama-S */
      ,@BF_Freight区分
/* PPCC表示 20241114 H.Kuriyama-E */          
      ,@BF_請求項目CD
      ,@BF_請求項目通貨CD
      ,@BF_請求項目単位CD
      ,@BF_請求項目単価
      ,@BF_備考
      ,@BF_運送形態CD
      ,@BF_発地2CD
      ,@BF_発地2住所
      ,@BF_着地2CD
      ,@BF_着地2住所        
      ,@BF_CHARGECD1
      ,@BF_CHARGE通貨単位CD1
      ,@BF_CHARGE単位CD1
      ,@BF_CHARGE単価1
      ,@BF_CHARGECD2
      ,@BF_CHARGE通貨単位CD2
      ,@BF_CHARGE単位CD2
      ,@BF_CHARGE単価2
      ,@BF_CHARGECD3
      ,@BF_CHARGE通貨単位CD3
      ,@BF_CHARGE単位CD3
      ,@BF_CHARGE単価3
      ,@BF_CHARGECD4
      ,@BF_CHARGE通貨単位CD4
      ,@BF_CHARGE単位CD4
      ,@BF_CHARGE単価4
      ,@BF_CHARGECD5
      ,@BF_CHARGE通貨単位CD5
      ,@BF_CHARGE単位CD5
      ,@BF_CHARGE単価5
      ,@BF_CHARGECD6
      ,@BF_CHARGE通貨単位CD6
      ,@BF_CHARGE単位CD6
      ,@BF_CHARGE単価6
      ,@BF_CHARGECD7
      ,@BF_CHARGE通貨単位CD7
      ,@BF_CHARGE単位CD7
      ,@BF_CHARGE単価7
      ,@BF_CHARGECD8
      ,@BF_CHARGE通貨単位CD8
      ,@BF_CHARGE単位CD8
      ,@BF_CHARGE単価8
      ,@BF_CHARGECD9
      ,@BF_CHARGE通貨単位CD9
      ,@BF_CHARGE単位CD9
      ,@BF_CHARGE単価9
      ,@BF_CHARGECD10
      ,@BF_CHARGE通貨単位CD10
      ,@BF_CHARGE単位CD10
      ,@BF_CHARGE単価10
      ,@BF_CHARGECD11
      ,@BF_CHARGE通貨単位CD11
      ,@BF_CHARGE単位CD11
      ,@BF_CHARGE単価11
      ,@BF_CHARGECD12
      ,@BF_CHARGE通貨単位CD12
      ,@BF_CHARGE単位CD12
      ,@BF_CHARGE単価12
      ,@BF_CHARGECD13
      ,@BF_CHARGE通貨単位CD13
      ,@BF_CHARGE単位CD13
      ,@BF_CHARGE単価13
      ,@BF_CHARGECD14
      ,@BF_CHARGE通貨単位CD14
      ,@BF_CHARGE単位CD14
      ,@BF_CHARGE単価14
      ,@BF_CHARGECD15
      ,@BF_CHARGE通貨単位CD15
      ,@BF_CHARGE単位CD15
      ,@BF_CHARGE単価15
      ,@BF_CHARGECD16
      ,@BF_CHARGE通貨単位CD16
      ,@BF_CHARGE単位CD16
      ,@BF_CHARGE単価16
      ,@BF_CHARGECD17
      ,@BF_CHARGE通貨単位CD17
      ,@BF_CHARGE単位CD17
      ,@BF_CHARGE単価17
      ,@BF_CHARGECD18
      ,@BF_CHARGE通貨単位CD18
      ,@BF_CHARGE単位CD18
      ,@BF_CHARGE単価18
      ,@BF_CHARGECD19
      ,@BF_CHARGE通貨単位CD19
      ,@BF_CHARGE単位CD19
      ,@BF_CHARGE単価19
      ,@BF_CHARGECD20
      ,@BF_CHARGE通貨単位CD20
      ,@BF_CHARGE単位CD20
      ,@BF_CHARGE単価20
      ,@BF_TTS通貨CD
      ,@BF_TTS単価
      ,@BF_BASEFREIGHT通貨CD
      ,@BF_BASEFREIGHT単価
      ,@BF_GRI通貨CD
      ,@BF_GRI単価
      ,@BF_FREETIME
      ,@BF_FREETIME備考
      ,@BF_合計概算
      ,@BF_粗利
      ,@BF_粗利率
      ,@BF_サーチャージ改定日
      ,@BF_D_O_CHARGECD
      ,@BF_D_O_CHARGE通貨単位CD
      ,@BF_D_O_CHARGE単位CD
      ,@BF_D_O_CHARGE単価
      ,@BF_連携状態FLG
      ,@BF_並び順_契約期間開始日
      ,@BF_並び順_契約期間終了日
      ,@BF_並び順_発地CD
      ,@BF_並び順_船社CD
      ,@BF_並び順_ルートCD
      ,@BF_並び順_着地CD
      ,@BF_並び順_FREETIME
      ,@BF_並び順_請求項目単位CD
      ,@BF_FAKフラグ
      ,@BF_仕入請求先CD
      ,GETDATE() -- CrtDatetime
      ,'WKWK_MITUMORI_DETAIL_CREATE'          -- CrtPgmID
      ,NULL          -- CrtUserID
      ,NULL          -- UpdDatetime
      ,NULL          -- UpdPgmID
      ,NULL          -- UpdUserID
	  --売価更新処理を追加 2025/11/27 Totec-S
      ,@BF_売価_CHARGE単価01
      ,@BF_売価_CHARGE単価02
      ,@BF_売価_CHARGE単価03
      ,@BF_売価_CHARGE単価04
      ,@BF_売価_CHARGE単価05
      ,@BF_売価_CHARGE単価06
      ,@BF_売価_CHARGE単価07
      ,@BF_売価_CHARGE単価08
      ,@BF_売価_CHARGE単価09
      ,@BF_売価_CHARGE単価10
      ,@BF_売価_CHARGE単価11
      ,@BF_売価_CHARGE単価12
      ,@BF_売価_CHARGE単価13
      ,@BF_売価_CHARGE単価14
      ,@BF_売価_CHARGE単価15
      ,@BF_売価_CHARGE単価16
      ,@BF_売価_CHARGE単価17
      ,@BF_売価_CHARGE単価18
      ,@BF_売価_CHARGE単価19
      ,@BF_売価_CHARGE単価20
      ,@WK_売価_GRI単価
      ,@WK_売価_BASEFREIGHT単価
	  --売価更新処理を追加 2025/11/27 Totec-E
      )

    -- 後処理

    -- CHARGECDを見積毎に統一
    UPDATE MM
    SET
        MM.CHARGECD1 = M_CHARGE.CHARGECD1
      , MM.CHARGECD2 = M_CHARGE.CHARGECD2
      , MM.CHARGECD3 = M_CHARGE.CHARGECD3
      , MM.CHARGECD4 = M_CHARGE.CHARGECD4
      , MM.CHARGECD5 = M_CHARGE.CHARGECD5
      , MM.CHARGECD6 = M_CHARGE.CHARGECD6
      , MM.CHARGECD7 = M_CHARGE.CHARGECD7
      , MM.CHARGECD8 = M_CHARGE.CHARGECD8
      , MM.CHARGECD9 = M_CHARGE.CHARGECD9
      , MM.CHARGECD10 = M_CHARGE.CHARGECD10
      , MM.CHARGECD11 = M_CHARGE.CHARGECD11
      , MM.CHARGECD12 = M_CHARGE.CHARGECD12
      , MM.CHARGECD13 = M_CHARGE.CHARGECD13
      , MM.CHARGECD14 = M_CHARGE.CHARGECD14
      , MM.CHARGECD15 = M_CHARGE.CHARGECD15
      , MM.CHARGECD16 = M_CHARGE.CHARGECD16
      , MM.CHARGECD17 = M_CHARGE.CHARGECD17
      , MM.CHARGECD18 = M_CHARGE.CHARGECD18
      , MM.CHARGECD19 = M_CHARGE.CHARGECD19
      , MM.CHARGECD20 = M_CHARGE.CHARGECD20
    FROM
      WK_見積明細情報 MM 
      INNER JOIN (
                    SELECT
                        A.WK_管理NO
                      , MAX(CHARGECD1) AS CHARGECD1
                      , MAX(CHARGECD2) AS CHARGECD2
                      , MAX(CHARGECD3) AS CHARGECD3
                      , MAX(CHARGECD4) AS CHARGECD4
                      , MAX(CHARGECD5) AS CHARGECD5
                      , MAX(CHARGECD6) AS CHARGECD6
                      , MAX(CHARGECD7) AS CHARGECD7
                      , MAX(CHARGECD8) AS CHARGECD8
                      , MAX(CHARGECD9) AS CHARGECD9
                      , MAX(CHARGECD10) AS CHARGECD10
                      , MAX(CHARGECD11) AS CHARGECD11
                      , MAX(CHARGECD12) AS CHARGECD12
                      , MAX(CHARGECD13) AS CHARGECD13
                      , MAX(CHARGECD14) AS CHARGECD14
                      , MAX(CHARGECD15) AS CHARGECD15
                      , MAX(CHARGECD16) AS CHARGECD16
                      , MAX(CHARGECD17) AS CHARGECD17
                      , MAX(CHARGECD18) AS CHARGECD18
                      , MAX(CHARGECD19) AS CHARGECD19
                      , MAX(CHARGECD20) AS CHARGECD20
                    FROM WK_見積明細情報 A
                   WHERE A.WK_管理NO = @WKWK_WK_管理NO
                GROUP BY A.WK_管理NO

                 ) M_CHARGE
      ON MM.WK_管理NO = M_CHARGE.WK_管理NO;


    --2023/11/8  WKWK_見積明細情報からWK_見積明細情報に移行する処理 Nomoto-E







    SET @out_return = 1;  -- 正常終了
  END TRY  
  BEGIN CATCH 
    SET @out_return = 0;  -- 異常終了
	SET @out_message = ERROR_MESSAGE();
  END CATCH;
END;
GO

