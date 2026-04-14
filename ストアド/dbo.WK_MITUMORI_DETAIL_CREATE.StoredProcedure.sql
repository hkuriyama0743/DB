USE [testfg]
GO

/****** Object:  StoredProcedure [dbo].[WK_MITUMORI_DETAIL_CREATE]    Script Date: 2026/01/20 9:40:11 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[WK_MITUMORI_DETAIL_CREATE]
  @in_kanri_no NVARCHAR(MAX)
, @in_tanto NVARCHAR(30)
, @out_run_no VARCHAR(36) OUTPUT
, @out_return BIT OUTPUT
, @out_message NVARCHAR(MAX) OUTPUT
AS
BEGIN
  BEGIN TRY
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

DECLARE @errmsg NVARCHAR(MAX);
--todo
--set @errmsg = '1'
--EXECUTE [loopback].[TESTSYSTEM].[dbo].[P_INS_T_SYSTEM_LOG] 1 , @errmsg  ,'' ,''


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
	--売価更新処理を追加 2025/11/27 Totec-E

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

	DECLARE @WK_管理NO NVARCHAR(36);


--set @errmsg = '2'
--EXECUTE [loopback].[TESTSYSTEM].[dbo].[P_INS_T_SYSTEM_LOG] 1 , @errmsg  ,'' ,''

    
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
       SI_SB.管理NO IN (SELECT value FROM STRING_SPLIT(@in_kanri_no, ','))

set @errmsg = '3'
EXECUTE [loopback].[TESTSYSTEM].[dbo].[P_INS_T_SYSTEM_LOG] 1 , @errmsg  ,'' ,''

    
    SET @out_run_no = CONVERT(VARCHAR(36), NEWID());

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
        SI_SB.管理NO IN (SELECT value FROM STRING_SPLIT(@in_kanri_no, ','))
      ORDER BY
        SI_SB.契約期間開始日, SI_SB.契約期間終了日,SI_SB.発地CD, SI_SB.着地CD, SI_SB.船社CD, SI_SB.ルートCD;

set @errmsg = '4'
EXECUTE [loopback].[TESTSYSTEM].[dbo].[P_INS_T_SYSTEM_LOG] 1 , @errmsg  ,'' ,''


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

	  --選択行の前回分の売価情報を取得
      SELECT TOP (1) 
             @売価_DOCFEE単価_前回         = TB.DOCFEE単価
           , @売価_DOCFEE2単価_前回        = TB.[DOCFEE※単価]
           , @売価_THC単価_前回            = TB.THC単価
           , @売価_LSS単価_前回            = TB.LSS単価
           , @売価_FAF単価_前回            = TB.FAF単価
           , @売価_YAS単価_前回            = TB.YAS単価
           , @売価_EBS単価_前回            = TB.EBS単価
           , @売価_CIC単価_前回            = TB.CIC単価
           , @売価_EMC単価_前回            = TB.EMC単価
           , @売価_PCS単価_前回            = TB.PCS単価
           , @売価_OBS単価_前回            = TB.OBS単価
           , @売価_PSF単価_前回            = TB.PSF単価
           , @売価_PSS単価_前回            = TB.PSS単価
           , @売価_SEALFEE単価_前回        = TB.SEALFEE単価
           , @売価_CML単価_前回            = TB.CML単価
           , @売価_AMS単価_前回            = TB.AMS単価
           , @売価_EFF単価_前回            = TB.EFF単価
           , @売価_CAF単価_前回            = TB.CAF単価
           , @売価_CRC単価_前回            = TB.CRC単価
           , @売価_T_S単価_前回            = TB.T_S単価
           , @売価_ADDITIONAL単価_前回     = TB.ADDITIONAL単価
           , @売価_HDS単価_前回            = TB.HDS単価
           , @売価_D_O交換費用2単価_前回   = TB.[D_O交換費用※単価]
           , @売価_EMC2単価_前回           = TB.[EMC※単価]
           , @売価_FAF_YAS_EBS単価_前回    = TB.FAF_YAS_EBS単価
           , @売価_SPCG単価_前回           = TB.SPCG単価
           , @売価_予備4単価_前回          = TB.予備4単価
           , @売価_予備5単価_前回          = TB.予備5単価
           , @売価_予備6単価_前回          = TB.予備6単価
           , @売価_予備7単価_前回          = TB.予備7単価
           , @売価_予備8単価_前回          = TB.予備8単価
           , @売価_予備9単価_前回          = TB.予備9単価
           , @売価_予備10単価_前回         = TB.予備10単価
           , @売価_予備11単価_前回         = TB.予備11単価
           , @売価_BASEFREIGHT単価_前回    = 0
           , @売価_GRI単価_前回            = TB.原価項目単価
           , @売価_TTS単価_前回            = 0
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
	  --売価更新処理を追加 2025/11/27 Totec-E　※比較元変更（売価⇒仕入）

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
        (@no, @売価_THCCD, @売価_THC通貨CD, @売価_THC原価CD, @売価_THC単価,  @売価_THC単価_前回);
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
		--売価更新処理を追加 2025/11/27
		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_CREATE_BAIKA
        VALUES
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

set @errmsg = '5'
EXECUTE [loopback].[TESTSYSTEM].[dbo].[P_INS_T_SYSTEM_LOG] 1 , @errmsg  ,'' ,''
	  
      -- 仕入の登録処理
      INSERT INTO WK_見積明細情報
      SELECT
          @out_run_no ,@in_tanto,'仕入', @管理NO, @in_tanto, NULL, NULL, '0000', NULL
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
       -- 2023/10/03 項目追加対応 Nomoto-S
        ,'1'       -- FAK_FLG
        ,@請求先CD --仕入請求先CD
        ,GETDATE() -- CrtDatetime
        ,'WK_MITUMORI_DETAIL_CREATE'          -- CrtPgmID
        ,NULL          -- CrtUserID
        ,NULL          -- UpdDatetime
        ,NULL          -- UpdPgmID
        ,NULL          -- UpdUserID
       -- 2023/10/03 項目追加対応 Nomoto-E
	   --売価更新処理を追加 2025/11/27 Totec-S
        ,NULL -- 売価_CHARGE単価01
	    ,NULL -- 売価_CHARGE単価02
	    ,NULL -- 売価_CHARGE単価03
	    ,NULL -- 売価_CHARGE単価04
	    ,NULL -- 売価_CHARGE単価05
	    ,NULL -- 売価_CHARGE単価06
	    ,NULL -- 売価_CHARGE単価07
	    ,NULL -- 売価_CHARGE単価08
	    ,NULL -- 売価_CHARGE単価09
	    ,NULL -- 売価_CHARGE単価10
	    ,NULL -- 売価_CHARGE単価11
	    ,NULL -- 売価_CHARGE単価12
	    ,NULL -- 売価_CHARGE単価13
	    ,NULL -- 売価_CHARGE単価14
	    ,NULL -- 売価_CHARGE単価15
	    ,NULL -- 売価_CHARGE単価16
	    ,NULL -- 売価_CHARGE単価17
	    ,NULL -- 売価_CHARGE単価18
	    ,NULL -- 売価_CHARGE単価19
	    ,NULL -- 売価_CHARGE20
        ,NULL -- 売価_GRI単価
        ,NULL -- 売価_BASEFREIGHT単価
	   --売価更新処理を追加 2025/11/27 Totec-E
      FROM
        #TEMP_WK_MITUMORI_DETAIL_CREATE_SIIRE;

set @errmsg = '6'
EXECUTE [loopback].[TESTSYSTEM].[dbo].[P_INS_T_SYSTEM_LOG] 1 , @errmsg  ,'' ,''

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

set @errmsg = '7'
EXECUTE [loopback].[TESTSYSTEM].[dbo].[P_INS_T_SYSTEM_LOG] 1 , @errmsg  ,'' ,''

	  
      INSERT INTO WK_見積明細情報
      SELECT 
          @out_run_no, @in_tanto, '売価タリフ', @管理NO, @in_tanto, @処理区分, NULL, '0000', NULL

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
       -- 2023/10/03 項目追加対応 Nomoto-S
         ,'1'       -- FAK_FLG
        ,@請求先CD --仕入請求先CD
        ,GETDATE() -- CrtDatetime
        ,'WK_MITUMORI_DETAIL_CREATE'          -- CrtPgmID
        ,NULL          -- CrtUserID
        ,NULL          -- UpdDatetime
        ,NULL          -- UpdPgmID
        ,NULL          -- UpdUserID
       -- 2023/10/03 項目追加対応 Nomoto-E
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
        ,@売価_GRI単価_前回    -- 売価_GRI単価
        ,@売価_BASEFREIGHT単価_前回   -- 売価_BASEFREIGHT単価
	   --売価更新処理を追加 2025/11/27 Totec-E
      FROM
        #TEMP_WK_MITUMORI_DETAIL_CREATE_BAIKA;

set @errmsg = '8'
EXECUTE [loopback].[TESTSYSTEM].[dbo].[P_INS_T_SYSTEM_LOG] 1 , @errmsg  ,'' ,''
       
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

set @errmsg = '9'
EXECUTE [loopback].[TESTSYSTEM].[dbo].[P_INS_T_SYSTEM_LOG] 1 , @errmsg  ,'' ,''

/*2024/09/11 [WK_見積条件情報]に追加する処理  Nomoto-S */
--    DELETE FROM WK_見積条件情報
--           WHERE 使用ユーザ = @in_tanto
    INSERT INTO WK_見積条件情報
      SELECT @out_run_no
            ,@in_tanto
            ,行NO
            ,条件内容 
        FROM M_見積条件情報
--
/*2024/09/11 [WK_見積条件情報]に追加する処理  Nomoto-E */



    SET @out_return = 1;  -- 正常終了
  END TRY  
  BEGIN CATCH 
    SET @out_return = 0;  -- 異常終了
	SET @out_message = ERROR_MESSAGE();
  END CATCH;
END;

GO

