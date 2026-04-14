USE [testfg]
GO

/****** Object:  StoredProcedure [dbo].[WK_MITUMORI_DETAIL_EDIT]    Script Date: 2026/01/20 9:40:41 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[WK_MITUMORI_DETAIL_EDIT]
  @in_mitumori_no NVARCHAR(14)
, @in_tanto NVARCHAR(30)
, @out_run_no VARCHAR(36) OUTPUT
, @out_return BIT OUTPUT
, @out_message NVARCHAR(MAX) OUTPUT
AS
BEGIN
  BEGIN TRY
    -- 一時テーブル_仕入(#TEMP_WK_MITUMORI_DETAIL_EDIT_SIIRE)定義
    IF OBJECT_ID(N'tempdb..#TEMP_WK_MITUMORI_DETAIL_EDIT_SIIRE', N'U') IS NOT NULL
      DROP TABLE #TEMP_WK_MITUMORI_DETAIL_EDIT_SIIRE;
    CREATE TABLE #TEMP_WK_MITUMORI_DETAIL_EDIT_SIIRE(
      No INT  
    , SurchargeCD NVARCHAR(4)
    , SurchargeTuukaTaniCD NVARCHAR(4)
    , SurchargeGenkaTaniCD NVARCHAR(4)
    , SurchargeTanka DECIMAL(12, 0)
	--売価更新処理を追加 2025/11/27 Totec
	, BaikaTanka DECIMAL(12, 0)
    );
    
    -- 一時テーブル_見積(#TEMP_WK_MITUMORI_DETAIL_EDIT_BAIKA)定義
    IF OBJECT_ID(N'tempdb..#TEMP_WK_MITUMORI_DETAIL_EDIT_BAIKA', N'U') IS NOT NULL
      DROP TABLE #TEMP_WK_MITUMORI_DETAIL_EDIT_BAIKA;
    CREATE TABLE #TEMP_WK_MITUMORI_DETAIL_EDIT_BAIKA(
      No INT  
    , SurchargeCD NVARCHAR(4)
    , SurchargeTuukaTaniCD NVARCHAR(4)
    , SurchargeGenkaTaniCD NVARCHAR(4)
    , SurchargeTanka DECIMAL(12, 0)
	--売価更新処理を追加 2025/11/27 Totec
	, BaikaTanka DECIMAL(12, 0)
    );

DECLARE @errmsg NVARCHAR(MAX);

--set @errmsg = '1'
--EXECUTE [loopback].[TESTSYSTEM].[dbo].[P_INS_T_SYSTEM_LOG] 1 , @errmsg  ,'' ,''

        
    DECLARE @no INT;
    -- カーソル値取得用変数
    -- 見積
    DECLARE @見積No NVARCHAR(14);
    DECLARE @管理No NVARCHAR(36);
    DECLARE @処理区分 NVARCHAR(1);
    DECLARE @成約NO NVARCHAR(12);
    DECLARE @成約NO枝番 NVARCHAR(4);
    DECLARE @成約NO行 NVARCHAR(2);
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
/* PPCC表示 20241114 H.Kuriyama-S */
    DECLARE @Freight区分 NVARCHAR(2);
/* PPCC表示 20241114 H.Kuriyama-E */
    DECLARE @請求項目CD NVARCHAR(4);
    DECLARE @請求項目通貨CD NVARCHAR(4);
    DECLARE @請求項目単位CD NVARCHAR(4);
    DECLARE @請求項目単価 DECIMAL(12);
    DECLARE @備考 NVARCHAR(100);
    DECLARE @運送形態CD NVARCHAR(4);
    DECLARE @発地2CD NVARCHAR(5);
    DECLARE @発地2住所 NVARCHAR(100);
    DECLARE @着地2CD NVARCHAR(5);
    DECLARE @着地2住所 NVARCHAR(100);
    DECLARE @ChargeCD1 NVARCHAR(4);
    DECLARE @Charge通貨単位CD1 NVARCHAR(4);
    DECLARE @Charge単位CD1 NVARCHAR(4);
    DECLARE @Charge単価1 DECIMAL(12);
    DECLARE @ChargeCD2 NVARCHAR(4);
    DECLARE @Charge通貨単位CD2 NVARCHAR(4);
    DECLARE @Charge単位CD2 NVARCHAR(4);
    DECLARE @Charge単価2 DECIMAL(12);
    DECLARE @ChargeCD3 NVARCHAR(4);
    DECLARE @Charge通貨単位CD3 NVARCHAR(4);
    DECLARE @Charge単位CD3 NVARCHAR(4);
    DECLARE @Charge単価3 DECIMAL(12);
    DECLARE @ChargeCD4 NVARCHAR(4);
    DECLARE @Charge通貨単位CD4 NVARCHAR(4);
    DECLARE @Charge単位CD4 NVARCHAR(4);
    DECLARE @Charge単価4 DECIMAL(12);
    DECLARE @ChargeCD5 NVARCHAR(4);
    DECLARE @Charge通貨単位CD5 NVARCHAR(4);
    DECLARE @Charge単位CD5 NVARCHAR(4);
    DECLARE @Charge単価5 DECIMAL(12);
    DECLARE @ChargeCD6 NVARCHAR(4);
    DECLARE @Charge通貨単位CD6 NVARCHAR(4);
    DECLARE @Charge単位CD6 NVARCHAR(4);
    DECLARE @Charge単価6 DECIMAL(12);
    DECLARE @ChargeCD7 NVARCHAR(4);
    DECLARE @Charge通貨単位CD7 NVARCHAR(4);
    DECLARE @Charge単位CD7 NVARCHAR(4);
    DECLARE @Charge単価7 DECIMAL(12);
    DECLARE @ChargeCD8 NVARCHAR(4);
    DECLARE @Charge通貨単位CD8 NVARCHAR(4);
    DECLARE @Charge単位CD8 NVARCHAR(4);
    DECLARE @Charge単価8 DECIMAL(12);
    DECLARE @ChargeCD9 NVARCHAR(4);
    DECLARE @Charge通貨単位CD9 NVARCHAR(4);
    DECLARE @Charge単位CD9 NVARCHAR(4);
    DECLARE @Charge単価9 DECIMAL(12);
    DECLARE @ChargeCD10 NVARCHAR(4);
    DECLARE @Charge通貨単位CD10 NVARCHAR(4);
    DECLARE @Charge単位CD10 NVARCHAR(4);
    DECLARE @Charge単価10 DECIMAL(12);
    DECLARE @ChargeCD11 NVARCHAR(4);
    DECLARE @Charge通貨単位CD11 NVARCHAR(4);
    DECLARE @Charge単位CD11 NVARCHAR(4);
    DECLARE @Charge単価11 DECIMAL(12);
    DECLARE @ChargeCD12 NVARCHAR(4);
    DECLARE @Charge通貨単位CD12 NVARCHAR(4);
    DECLARE @Charge単位CD12 NVARCHAR(4);
    DECLARE @Charge単価12 DECIMAL(12);
    DECLARE @ChargeCD13 NVARCHAR(4);
    DECLARE @Charge通貨単位CD13 NVARCHAR(4);
    DECLARE @Charge単位CD13 NVARCHAR(4);
    DECLARE @Charge単価13 DECIMAL(12);
    DECLARE @ChargeCD14 NVARCHAR(4);
    DECLARE @Charge通貨単位CD14 NVARCHAR(4);
    DECLARE @Charge単位CD14 NVARCHAR(4);
    DECLARE @Charge単価14 DECIMAL(12);
    DECLARE @ChargeCD15 NVARCHAR(4);
    DECLARE @Charge通貨単位CD15 NVARCHAR(4);
    DECLARE @Charge単位CD15 NVARCHAR(4);
    DECLARE @Charge単価15 DECIMAL(12);
    DECLARE @ChargeCD16 NVARCHAR(4);
    DECLARE @Charge通貨単位CD16 NVARCHAR(4);
    DECLARE @Charge単位CD16 NVARCHAR(4);
    DECLARE @Charge単価16 DECIMAL(12);
    DECLARE @ChargeCD17 NVARCHAR(4);
    DECLARE @Charge通貨単位CD17 NVARCHAR(4);
    DECLARE @Charge単位CD17 NVARCHAR(4);
    DECLARE @Charge単価17 DECIMAL(12);
    DECLARE @ChargeCD18 NVARCHAR(4);
    DECLARE @Charge通貨単位CD18 NVARCHAR(4);
    DECLARE @Charge単位CD18 NVARCHAR(4);
    DECLARE @Charge単価18 DECIMAL(12);
    DECLARE @ChargeCD19 NVARCHAR(4);
    DECLARE @Charge通貨単位CD19 NVARCHAR(4);
    DECLARE @Charge単位CD19 NVARCHAR(4);
    DECLARE @Charge単価19 DECIMAL(12);
    DECLARE @ChargeCD20 NVARCHAR(4);
    DECLARE @Charge通貨単位CD20 NVARCHAR(4);
    DECLARE @Charge単位CD20 NVARCHAR(4);
    DECLARE @Charge単価20 DECIMAL(12);
    DECLARE @TTS通貨CD NVARCHAR(4);
    DECLARE @TTS単価 DECIMAL(12);
    DECLARE @BaseFreight通貨CD NVARCHAR(4);
    DECLARE @BaseFreight単価 DECIMAL(12);
    DECLARE @GRI通貨CD NVARCHAR(4);
    DECLARE @GRI単価 DECIMAL(12);
    DECLARE @FreeTime NVARCHAR(10);
    DECLARE @FreeTime備考 NVARCHAR(100);
    DECLARE @合計概算 DECIMAL(12);
    DECLARE @粗利 DECIMAL(12);
/* 2025/09/17  DECIMAL(5)⇒DECIMAL(5,2)へ修正 Totec.S.Monden-S*/
    DECLARE @粗利率 DECIMAL(5,2);
/* 2025/09/17  DECIMAL(5)⇒DECIMAL(5,2)へ修正 Totec.S.Monden-S*/
    DECLARE @サーチャージ改定日 DATE;
    DECLARE @D_O_CHARGECD NVARCHAR(4);
    DECLARE @D_O_CHARGE通貨単位CD NVARCHAR(4);
    DECLARE @D_O_CHARGE単位CD NVARCHAR(4);
    DECLARE @D_O_CHARGE単価 DECIMAL(12);
    DECLARE @連携状態FLG NVARCHAR(1);

	-- 仕入
	DECLARE @仕入_成約NO NVARCHAR(12);
    DECLARE @仕入_成約NO枝番 NVARCHAR(4);
    DECLARE @仕入_成約NO行 NVARCHAR(2);
    DECLARE @仕入_貨物区分 NVARCHAR(1);
    DECLARE @仕入_契約顧客区分 NVARCHAR(1);
    DECLARE @仕入_請求先CD NVARCHAR(9);
    DECLARE @仕入_成約先状況1 NVARCHAR(50);
    DECLARE @仕入_成約先状況2 NVARCHAR(50);
    DECLARE @仕入_成約先状況3 NVARCHAR(50);
    DECLARE @仕入_成約先状況4 NVARCHAR(50);
    DECLARE @仕入_成約先状況5 NVARCHAR(50);
    DECLARE @仕入_成約先状況6 NVARCHAR(50);
    DECLARE @仕入_作業形態CD NVARCHAR(4);
    DECLARE @仕入_契約期間開始日 DATE;
    DECLARE @仕入_契約期間終了日 DATE;
    DECLARE @仕入_原価項目CD NVARCHAR(4);
    DECLARE @仕入_原価項目通貨CD NVARCHAR(4);
    DECLARE @仕入_原価項目単位CD NVARCHAR(4);
    DECLARE @仕入_原価項目単価 DECIMAL(12, 0);
    DECLARE @仕入_備考 NVARCHAR(100);
    DECLARE @仕入_発地CD NVARCHAR(5);
    DECLARE @仕入_船社CD NVARCHAR(3);
    DECLARE @仕入_ルートCD NVARCHAR(5);
    DECLARE @仕入_着地CD NVARCHAR(5);
    DECLARE @仕入_DOCFEECD NVARCHAR(4);
    DECLARE @仕入_DOCFEE通貨CD NVARCHAR(4);
    DECLARE @仕入_DOCFEE原価CD NVARCHAR(4);
    DECLARE @仕入_DOCFEE単価 DECIMAL(12, 0);
    DECLARE @仕入_DOCFEE2CD NVARCHAR(4);
    DECLARE @仕入_DOCFEE2通貨CD NVARCHAR(4);
    DECLARE @仕入_DOCFEE2原価CD NVARCHAR(4);
    DECLARE @仕入_DOCFEE2単価 DECIMAL(12, 0);
    DECLARE @仕入_THCCD NVARCHAR(4);
    DECLARE @仕入_THC通貨CD NVARCHAR(4);
    DECLARE @仕入_THC原価CD NVARCHAR(4);
    DECLARE @仕入_THC単価 DECIMAL(12, 0);
    DECLARE @仕入_LSSCD NVARCHAR(4);
    DECLARE @仕入_LSS通貨CD NVARCHAR(4);
    DECLARE @仕入_LSS原価CD NVARCHAR(4);
    DECLARE @仕入_LSS単価 DECIMAL(12, 0);
    DECLARE @仕入_FAFCD NVARCHAR(4);
    DECLARE @仕入_FAF通貨CD NVARCHAR(4);
    DECLARE @仕入_FAF原価CD NVARCHAR(4);
    DECLARE @仕入_FAF単価 DECIMAL(12, 0);
    DECLARE @仕入_YASCD NVARCHAR(4);
    DECLARE @仕入_YAS通貨CD NVARCHAR(4);
    DECLARE @仕入_YAS原価CD NVARCHAR(4);
    DECLARE @仕入_YAS単価 DECIMAL(12, 0);
    DECLARE @仕入_EBSCD NVARCHAR(4);
    DECLARE @仕入_EBS通貨CD NVARCHAR(4);
    DECLARE @仕入_EBS原価CD NVARCHAR(4);
    DECLARE @仕入_EBS単価 DECIMAL(12, 0);
    DECLARE @仕入_CICCD NVARCHAR(4);
    DECLARE @仕入_CIC通貨CD NVARCHAR(4);
    DECLARE @仕入_CIC原価CD NVARCHAR(4);
    DECLARE @仕入_CIC単価 DECIMAL(12, 0);
    DECLARE @仕入_EMCCD NVARCHAR(4);
    DECLARE @仕入_EMC通貨CD NVARCHAR(4);
    DECLARE @仕入_EMC原価CD NVARCHAR(4);
    DECLARE @仕入_EMC単価 DECIMAL(12, 0);
    DECLARE @仕入_PCSCD NVARCHAR(4);
    DECLARE @仕入_PCS通貨CD NVARCHAR(4);
    DECLARE @仕入_PCS原価CD NVARCHAR(4);
    DECLARE @仕入_PCS単価 DECIMAL(12, 0);
    DECLARE @仕入_OBSCD NVARCHAR(4);
    DECLARE @仕入_OBS通貨CD NVARCHAR(4);
    DECLARE @仕入_OBS原価CD NVARCHAR(4);
    DECLARE @仕入_OBS単価 DECIMAL(12, 0);
    DECLARE @仕入_PSFCD NVARCHAR(4);
    DECLARE @仕入_PSF通貨CD NVARCHAR(4);
    DECLARE @仕入_PSF原価CD NVARCHAR(4);
    DECLARE @仕入_PSF単価 DECIMAL(12, 0);
    DECLARE @仕入_PSSCD NVARCHAR(4);
    DECLARE @仕入_PSS通貨CD NVARCHAR(4);
    DECLARE @仕入_PSS原価CD NVARCHAR(4);
    DECLARE @仕入_PSS単価 DECIMAL(12, 0);
    DECLARE @仕入_SEALFEECD NVARCHAR(4);
    DECLARE @仕入_SEALFEE通貨CD NVARCHAR(4);
    DECLARE @仕入_SEALFEE原価CD NVARCHAR(4);
    DECLARE @仕入_SEALFEE単価 DECIMAL(12, 0);
    DECLARE @仕入_CMLCD NVARCHAR(4);
    DECLARE @仕入_CML通貨CD NVARCHAR(4);
    DECLARE @仕入_CML原価CD NVARCHAR(4);
    DECLARE @仕入_CML単価 DECIMAL(12, 0);
    DECLARE @仕入_AMSCD NVARCHAR(4);
    DECLARE @仕入_AMS通貨CD NVARCHAR(4);
    DECLARE @仕入_AMS原価CD NVARCHAR(4);
    DECLARE @仕入_AMS単価 DECIMAL(12, 0);
    DECLARE @仕入_EFFCD NVARCHAR(4);
    DECLARE @仕入_EFF通貨CD NVARCHAR(4);
    DECLARE @仕入_EFF原価CD NVARCHAR(4);
    DECLARE @仕入_EFF単価 DECIMAL(12, 0);
    DECLARE @仕入_CAFCD NVARCHAR(4);
    DECLARE @仕入_CAF通貨CD NVARCHAR(4);
    DECLARE @仕入_CAF原価CD NVARCHAR(4);
    DECLARE @仕入_CAF単価 DECIMAL(12, 0);
    DECLARE @仕入_CRCCD NVARCHAR(4);
    DECLARE @仕入_CRC通貨CD NVARCHAR(4);
    DECLARE @仕入_CRC原価CD NVARCHAR(4);
    DECLARE @仕入_CRC単価 DECIMAL(12, 0);
    DECLARE @仕入_T_SCD NVARCHAR(4);
    DECLARE @仕入_T_S通貨CD NVARCHAR(4);
    DECLARE @仕入_T_S原価CD NVARCHAR(4);
    DECLARE @仕入_T_S単価 DECIMAL(12, 0);
    DECLARE @仕入_ADDITIONALCD NVARCHAR(4);
    DECLARE @仕入_ADDITIONAL通貨CD NVARCHAR(4);
    DECLARE @仕入_ADDITIONAL原価CD NVARCHAR(4);
    DECLARE @仕入_ADDITIONAL単価 DECIMAL(12, 0);
    DECLARE @仕入_HDSCD NVARCHAR(4);
    DECLARE @仕入_HDS通貨CD NVARCHAR(4);
    DECLARE @仕入_HDS原価CD NVARCHAR(4);
    DECLARE @仕入_HDS単価 DECIMAL(12, 0);
    DECLARE @仕入_D_O交換費用2CD NVARCHAR(4);
    DECLARE @仕入_D_O交換費用2通貨CD NVARCHAR(4);
    DECLARE @仕入_D_O交換費用2原価CD NVARCHAR(4);
    DECLARE @仕入_D_O交換費用2単価 DECIMAL(12, 0);
    DECLARE @仕入_EMC2CD NVARCHAR(4);
    DECLARE @仕入_EMC2通貨CD NVARCHAR(4);
    DECLARE @仕入_EMC2原価CD NVARCHAR(4);
    DECLARE @仕入_EMC2単価 DECIMAL(12, 0);
    DECLARE @仕入_FAF_YAS_EBSCD NVARCHAR(4);
    DECLARE @仕入_FAF_YAS_EBS通貨CD NVARCHAR(4);
    DECLARE @仕入_FAF_YAS_EBS原価CD NVARCHAR(4);
    DECLARE @仕入_FAF_YAS_EBS単価 DECIMAL(12, 0);
    DECLARE @仕入_SPCGCD NVARCHAR(4);
    DECLARE @仕入_SPCG通貨CD NVARCHAR(4);
    DECLARE @仕入_SPCG原価CD NVARCHAR(4);
    DECLARE @仕入_SPCG単価 DECIMAL(12, 0);
    DECLARE @仕入_予備4CD NVARCHAR(4);
    DECLARE @仕入_予備4通貨CD NVARCHAR(4);
    DECLARE @仕入_予備4原価CD NVARCHAR(4);
    DECLARE @仕入_予備4単価 DECIMAL(12, 0);
    DECLARE @仕入_予備5CD NVARCHAR(4);
    DECLARE @仕入_予備5通貨CD NVARCHAR(4);
    DECLARE @仕入_予備5原価CD NVARCHAR(4);
    DECLARE @仕入_予備5単価 DECIMAL(12, 0);
    DECLARE @仕入_予備6CD NVARCHAR(4);
    DECLARE @仕入_予備6通貨CD NVARCHAR(4);
    DECLARE @仕入_予備6原価CD NVARCHAR(4);
    DECLARE @仕入_予備6単価 DECIMAL(12, 0);
    DECLARE @仕入_予備7CD NVARCHAR(4);
    DECLARE @仕入_予備7通貨CD NVARCHAR(4);
    DECLARE @仕入_予備7原価CD NVARCHAR(4);
    DECLARE @仕入_予備7単価 DECIMAL(12, 0);
    DECLARE @仕入_予備8CD NVARCHAR(4);
    DECLARE @仕入_予備8通貨CD NVARCHAR(4);
    DECLARE @仕入_予備8原価CD NVARCHAR(4);
    DECLARE @仕入_予備8単価 DECIMAL(12, 0);
    DECLARE @仕入_予備9CD NVARCHAR(4);
    DECLARE @仕入_予備9通貨CD NVARCHAR(4);
    DECLARE @仕入_予備9原価CD NVARCHAR(4);
    DECLARE @仕入_予備9単価 DECIMAL(12, 0);
    DECLARE @仕入_予備10CD NVARCHAR(4);
    DECLARE @仕入_予備10通貨CD NVARCHAR(4);
    DECLARE @仕入_予備10原価CD NVARCHAR(4);
    DECLARE @仕入_予備10単価 DECIMAL(12, 0);
    DECLARE @仕入_予備11CD NVARCHAR(4);
    DECLARE @仕入_予備11通貨CD NVARCHAR(4);
    DECLARE @仕入_予備11原価CD NVARCHAR(4);
    DECLARE @仕入_予備11単価 DECIMAL(12, 0);
    DECLARE @仕入_FreeTime NVARCHAR(10);
    DECLARE @仕入_FreeTime備考 NVARCHAR(100);
    DECLARE @仕入_外貨合計 DECIMAL(12, 0);
    DECLARE @仕入_円合計 DECIMAL(12, 0);
	DECLARE @仕入_合計概算 DECIMAL(12, 0);

    DECLARE @surcharge_data dbo.SURCHARGE_TYPE2;
	-- サーチャージ取得ストアド_返却値
	DECLARE	@out_surcharge_cd nvarchar(4);
	DECLARE	@out_surcharge_tani nvarchar(4);
	DECLARE	@out_surcharge_tuuka nvarchar(4);
	DECLARE	@out_surcharge_tanka decimal(12, 0);
    --売価更新処理を追加 2025/11/27 Totec
	DECLARE	@out_baika_tanka decimal(12, 0);
	DECLARE	@out_get_surcharge_return BIT ;
    DECLARE	@out_get_surcharge_message NVARCHAR(MAX);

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

	--売価更新処理を追加 2025/11/27 Totec-S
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
	DECLARE @売価_D_OFEE2CD NVARCHAR(4);
    DECLARE @売価_D_OFEE2通貨CD NVARCHAR(4);
    DECLARE @売価_D_OFEE2原価CD NVARCHAR(4);
    DECLARE @売価_D_OFEE2単価 DECIMAL(12, 0);
    DECLARE @売価_CFSCHGCD NVARCHAR(4);
    DECLARE @売価_CFSCHG通貨CD NVARCHAR(4);
    DECLARE @売価_CFSCHG原価CD NVARCHAR(4);
    DECLARE @売価_CFSCHG単価 DECIMAL(12, 0);
    DECLARE @売価_DRSCD NVARCHAR(4);
    DECLARE @売価_DRS通貨CD NVARCHAR(4);
    DECLARE @売価_DRS原価CD NVARCHAR(4);
    DECLARE @売価_DRS単価 DECIMAL(12, 0);
    DECLARE @売価_HDCCD NVARCHAR(4);
    DECLARE @売価_HDC通貨CD NVARCHAR(4);
    DECLARE @売価_HDC原価CD NVARCHAR(4);
    DECLARE @売価_HDC単価 DECIMAL(12, 0);
    DECLARE @売価_搬出料CD NVARCHAR(4);
    DECLARE @売価_搬出料通貨CD NVARCHAR(4);
    DECLARE @売価_搬出料原価CD NVARCHAR(4);
    DECLARE @売価_搬出料単価 DECIMAL(12, 0);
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
    DECLARE @売価_TTS通貨CD NVARCHAR(4);
    DECLARE @売価_TTS単価 DECIMAL(12, 0);
    DECLARE @売価_BASEFREIGHT通貨CD NVARCHAR(4);
    DECLARE @売価_BASEFREIGHT単価 DECIMAL(12, 0);
    DECLARE @売価_GRI通貨CD NVARCHAR(4);
    DECLARE @売価_GRI単価 DECIMAL(12, 0);
	--売価更新処理を追加 2025/11/27 Totec-E

--set @errmsg = '2'
--EXECUTE [loopback].[TESTSYSTEM].[dbo].[P_INS_T_SYSTEM_LOG] 1 , @errmsg  ,'' ,''
    
    -- サーチャージ前詰め対象フラグ
    SELECT
        @SURCHARGE01FLG = CASE WHEN COUNT(CHARGECD1) > 0 THEN 1 ELSE 0 END
      , @SURCHARGE02FLG = CASE WHEN COUNT(CHARGECD2) > 0 THEN 1 ELSE 0 END
      , @SURCHARGE03FLG = CASE WHEN COUNT(CHARGECD3) > 0 THEN 1 ELSE 0 END
      , @SURCHARGE04FLG = CASE WHEN COUNT(CHARGECD4) > 0 THEN 1 ELSE 0 END
      , @SURCHARGE05FLG = CASE WHEN COUNT(CHARGECD5) > 0 THEN 1 ELSE 0 END
      , @SURCHARGE06FLG = CASE WHEN COUNT(CHARGECD6) > 0 THEN 1 ELSE 0 END
      , @SURCHARGE07FLG = CASE WHEN COUNT(CHARGECD7) > 0 THEN 1 ELSE 0 END
      , @SURCHARGE08FLG = CASE WHEN COUNT(CHARGECD8) > 0 THEN 1 ELSE 0 END
      , @SURCHARGE09FLG = CASE WHEN COUNT(CHARGECD9) > 0 THEN 1 ELSE 0 END
      , @SURCHARGE10FLG = CASE WHEN COUNT(CHARGECD10) > 0 THEN 1 ELSE 0 END
      , @SURCHARGE11FLG = CASE WHEN COUNT(CHARGECD11) > 0 THEN 1 ELSE 0 END
      , @SURCHARGE12FLG = CASE WHEN COUNT(CHARGECD12) > 0 THEN 1 ELSE 0 END
      , @SURCHARGE13FLG = CASE WHEN COUNT(CHARGECD13) > 0 THEN 1 ELSE 0 END
      , @SURCHARGE14FLG = CASE WHEN COUNT(CHARGECD14) > 0 THEN 1 ELSE 0 END
      , @SURCHARGE15FLG = CASE WHEN COUNT(CHARGECD15) > 0 THEN 1 ELSE 0 END
      , @SURCHARGE16FLG = CASE WHEN COUNT(CHARGECD16) > 0 THEN 1 ELSE 0 END
      , @SURCHARGE17FLG = CASE WHEN COUNT(CHARGECD17) > 0 THEN 1 ELSE 0 END
      , @SURCHARGE18FLG = CASE WHEN COUNT(CHARGECD18) > 0 THEN 1 ELSE 0 END
      , @SURCHARGE19FLG = CASE WHEN COUNT(CHARGECD19) > 0 THEN 1 ELSE 0 END
      , @SURCHARGE20FLG = CASE WHEN COUNT(CHARGECD20) > 0 THEN 1 ELSE 0 END
    FROM
      T_見積明細情報
	WHERE
	  見積NO = @in_mitumori_no;

--set @errmsg = '3'
--EXECUTE [loopback].[TESTSYSTEM].[dbo].[P_INS_T_SYSTEM_LOG] 1 , @errmsg  ,'' ,''


    SET @out_run_no = CONVERT(VARCHAR(36), NEWID());
    
	-- カーソル宣言 
    DECLARE cur CURSOR
      LOCAL FAST_FORWARD 
    FOR
      SELECT
        -- 見積データ
          管理No       , 処理区分
        , 成約NO       , 成約NO枝番          , 成約NO行
        , 貨物区分     , 契約顧客区分        , 請求先CD
        , 成約先状況1  , 成約先状況2         , 成約先状況3
        , 成約先状況4  , 成約先状況5         , 成約先状況6
        , 作業形態CD   , 荷主CD              , 契約期間開始日    , 契約期間終了日
        , 発地CD       , 船社CD              , ルートCD          , 着地CD
/* PPCC表示 20241114 H.Kuriyama-S */
        , Freight区分
/* PPCC表示 20241114 H.Kuriyama-E */
        , 請求項目CD   , 請求項目通貨CD      , 請求項目単位CD    , 請求項目単価
        , 備考         , 運送形態CD                               
        , 発地2CD      , 発地2住所           , 着地2CD           , 着地2住所
        , ChargeCD1    , Charge通貨単位CD1   , Charge単位CD1     , Charge単価1
        , ChargeCD2    , Charge通貨単位CD2   , Charge単位CD2     , Charge単価2
        , ChargeCD3    , Charge通貨単位CD3   , Charge単位CD3     , Charge単価3
        , ChargeCD4    , Charge通貨単位CD4   , Charge単位CD4     , Charge単価4
        , ChargeCD5    , Charge通貨単位CD5   , Charge単位CD5     , Charge単価5
        , ChargeCD6    , Charge通貨単位CD6   , Charge単位CD6     , Charge単価6
        , ChargeCD7    , Charge通貨単位CD7   , Charge単位CD7     , Charge単価7
        , ChargeCD8    , Charge通貨単位CD8   , Charge単位CD8     , Charge単価8
        , ChargeCD9    , Charge通貨単位CD9   , Charge単位CD9     , Charge単価9
        , ChargeCD10   , Charge通貨単位CD10  , Charge単位CD10    , Charge単価10
        , ChargeCD11   , Charge通貨単位CD11  , Charge単位CD11    , Charge単価11
        , ChargeCD12   , Charge通貨単位CD12  , Charge単位CD12    , Charge単価12
        , ChargeCD13   , Charge通貨単位CD13  , Charge単位CD13    , Charge単価13
        , ChargeCD14   , Charge通貨単位CD14  , Charge単位CD14    , Charge単価14
        , ChargeCD15   , Charge通貨単位CD15  , Charge単位CD15    , Charge単価15
        , ChargeCD16   , Charge通貨単位CD16  , Charge単位CD16    , Charge単価16
        , ChargeCD17   , Charge通貨単位CD17  , Charge単位CD17    , Charge単価17
        , ChargeCD18   , Charge通貨単位CD18  , Charge単位CD18    , Charge単価18
        , ChargeCD19   , Charge通貨単位CD19  , Charge単位CD19    , Charge単価19
        , ChargeCD20   , Charge通貨単位CD20  , Charge単位CD20    , Charge単価20
        , TTS通貨CD    , TTS単価             , BaseFreight通貨CD , BaseFreight単価   
        , GRI通貨CD    , GRI単価             , FreeTime          , FreeTime備考      
        , 合計概算     , 粗利                , 粗利率            , サーチャージ改定日
        , D_O_CHARGECD , D_O_CHARGE通貨単位CD, D_O_CHARGE単位CD  , D_O_CHARGE単価    
        , 連携状態FLG 
        -- 仕入データ
        , 仕入_請求先CD         
        , 仕入_成約先状況1       ,  仕入_成約先状況2          , 仕入_成約先状況3           
        , 仕入_成約先状況4       ,  仕入_成約先状況5          , 仕入_成約先状況6 
        , 仕入_契約期間開始日    ,  仕入_契約期間終了日                               
        , 仕入_原価項目CD        ,  仕入_原価項目通貨CD       , 仕入_原価項目単位CD        , 仕入_原価項目単価
        , 仕入_備考              ,  仕入_発地CD               , 仕入_船社CD                , 仕入_ルートCD           , 仕入_着地CD 
        , 仕入_DOCFEECD          ,  仕入_DOCFEE通貨CD         , 仕入_DOCFEE原価CD          , 仕入_DOCFEE単価
        , [仕入_DOCFEE※CD]      ,  [仕入_DOCFEE※通貨CD]     , [仕入_DOCFEE※原価CD]      , [仕入_DOCFEE※単価]
        , 仕入_THCCD             ,  仕入_THC通貨CD            , 仕入_THC原価CD             , 仕入_THC単価
        , 仕入_LSSCD             ,  仕入_LSS通貨CD            , 仕入_LSS原価CD             , 仕入_LSS単価
        , 仕入_FAFCD             ,  仕入_FAF通貨CD            , 仕入_FAF原価CD             , 仕入_FAF単価
        , 仕入_YASCD             ,  仕入_YAS通貨CD            , 仕入_YAS原価CD             , 仕入_YAS単価
        , 仕入_EBSCD             ,  仕入_EBS通貨CD            , 仕入_EBS原価CD             , 仕入_EBS単価
        , 仕入_CICCD             ,  仕入_CIC通貨CD            , 仕入_CIC原価CD             , 仕入_CIC単価
        , 仕入_EMCCD             ,  仕入_EMC通貨CD            , 仕入_EMC原価CD             , 仕入_EMC単価
        , 仕入_PCSCD             ,  仕入_PCS通貨CD            , 仕入_PCS原価CD             , 仕入_PCS単価
        , 仕入_OBSCD             ,  仕入_OBS通貨CD            , 仕入_OBS原価CD             , 仕入_OBS単価
        , 仕入_PSFCD             ,  仕入_PSF通貨CD            , 仕入_PSF原価CD             , 仕入_PSF単価
        , 仕入_PSSCD             ,  仕入_PSS通貨CD            , 仕入_PSS原価CD             , 仕入_PSS単価
        , 仕入_SEALFEECD         ,  仕入_SEALFEE通貨CD        , 仕入_SEALFEE原価CD         , 仕入_SEALFEE単価
        , 仕入_CMLCD             ,  仕入_CML通貨CD            , 仕入_CML原価CD             , 仕入_CML単価
        , 仕入_AMSCD             ,  仕入_AMS通貨CD            , 仕入_AMS原価CD             , 仕入_AMS単価
        , 仕入_EFFCD             ,  仕入_EFF通貨CD            , 仕入_EFF原価CD             , 仕入_EFF単価
        , 仕入_CAFCD             ,  仕入_CAF通貨CD            , 仕入_CAF原価CD             , 仕入_CAF単価
        , 仕入_CRCCD             ,  仕入_CRC通貨CD            , 仕入_CRC原価CD             , 仕入_CRC単価
        , 仕入_T_SCD             ,  仕入_T_S通貨CD            , 仕入_T_S原価CD             , 仕入_T_S単価
        , 仕入_ADDITIONALCD      ,  仕入_ADDITIONAL通貨CD     , 仕入_ADDITIONAL原価CD      , 仕入_ADDITIONAL単価
        , 仕入_HDSCD             ,  仕入_HDS通貨CD            , 仕入_HDS原価CD             , 仕入_HDS単価
        , [仕入_D_O交換費用※CD] ,  [仕入_D_O交換費用※通貨CD], [仕入_D_O交換費用※原価CD] , [仕入_D_O交換費用※単価]
        , [仕入_EMC※CD]         ,  [仕入_EMC※通貨CD]        , [仕入_EMC※原価CD]         , [仕入_EMC※単価]
        , 仕入_FAF_YAS_EBSCD     ,  仕入_FAF_YAS_EBS通貨CD    , 仕入_FAF_YAS_EBS原価CD     , 仕入_FAF_YAS_EBS単価    
        , 仕入_SPCGCD           ,  仕入_SPCG通貨CD          , 仕入_SPCG原価CD           , 仕入_SPCG単価
        , 仕入_予備4CD           ,  仕入_予備4通貨CD          , 仕入_予備4原価CD           , 仕入_予備4単価
        , 仕入_予備5CD           ,  仕入_予備5通貨CD          , 仕入_予備5原価CD           , 仕入_予備5単価
        , 仕入_予備6CD           ,  仕入_予備6通貨CD          , 仕入_予備6原価CD           , 仕入_予備6単価
        , 仕入_予備7CD           ,  仕入_予備7通貨CD          , 仕入_予備7原価CD           , 仕入_予備7単価
        , 仕入_予備8CD           ,  仕入_予備8通貨CD          , 仕入_予備8原価CD           , 仕入_予備8単価
        , 仕入_予備9CD           ,  仕入_予備9通貨CD          , 仕入_予備9原価CD           , 仕入_予備9単価
        , 仕入_予備10CD          ,  仕入_予備10通貨CD         , 仕入_予備10原価CD          , 仕入_予備10単価
        , 仕入_予備11CD          ,  仕入_予備11通貨CD         , 仕入_予備11原価CD          , 仕入_予備11単価
        , 仕入_FreeTime          ,  仕入_FreeTime備考         , 仕入_外貨合計              , 仕入_円合計
		--売価更新処理を追加 2025/11/27 Totec-S
		-- 売価情報
        , 売価_DOCFEECD          ,  売価_DOCFEE通貨CD        , 売価_DOCFEE原価CD          , 売価_DOCFEE単価
		, "売価_DOCFEE※CD"      , "売価_DOCFEE※通貨CD"     , "売価_DOCFEE※原価CD"      , "売価_DOCFEE※単価"
        , 売価_THCCD             , 売価_THC通貨CD            , 売価_THC原価CD             , 売価_THC単価
        , 売価_LSSCD             , 売価_LSS通貨CD            , 売価_LSS原価CD             , 売価_LSS単価
        , 売価_FAFCD             , 売価_FAF通貨CD            , 売価_FAF原価CD             , 売価_FAF単価
        , 売価_YASCD             , 売価_YAS通貨CD            , 売価_YAS原価CD             , 売価_YAS単価
        , 売価_EBSCD             , 売価_EBS通貨CD            , 売価_EBS原価CD             , 売価_EBS単価
        , 売価_CICCD             , 売価_CIC通貨CD            , 売価_CIC原価CD             , 売価_CIC単価
        , 売価_EMCCD             , 売価_EMC通貨CD            , 売価_EMC原価CD             , 売価_EMC単価
        , 売価_PCSCD             , 売価_PCS通貨CD            , 売価_PCS原価CD             , 売価_PCS単価
        , 売価_OBSCD             , 売価_OBS通貨CD            , 売価_OBS原価CD             , 売価_OBS単価
        , 売価_PSFCD             , 売価_PSF通貨CD            , 売価_PSF原価CD             , 売価_PSF単価
        , 売価_PSSCD             , 売価_PSS通貨CD            , 売価_PSS原価CD             , 売価_PSS単価
        , 売価_SEALFEECD         , 売価_SEALFEE通貨CD        , 売価_SEALFEE原価CD         , 売価_SEALFEE単価
        , 売価_CMLCD             , 売価_CML通貨CD            , 売価_CML原価CD             , 売価_CML単価
        , 売価_AMSCD             , 売価_AMS通貨CD            , 売価_AMS原価CD             , 売価_AMS単価
        , 売価_EFFCD             , 売価_EFF通貨CD            , 売価_EFF原価CD             , 売価_EFF単価
        , 売価_CAFCD             , 売価_CAF通貨CD            , 売価_CAF原価CD             , 売価_CAF単価
        , 売価_CRCCD             , 売価_CRC通貨CD            , 売価_CRC原価CD             , 売価_CRC単価
        , 売価_T_SCD             , 売価_T_S通貨CD            , 売価_T_S原価CD             , 売価_T_S単価
        , 売価_ADDITIONALCD      , 売価_ADDITIONAL通貨CD     , 売価_ADDITIONAL原価CD      , 売価_ADDITIONAL単価
        , 売価_HDSCD             , 売価_HDS通貨CD            , 売価_HDS原価CD             , 売価_HDS単価
		, "売価_D_O交換費用※CD"  , "売価_D_O交換費用※通貨CD" , "売価_D_O交換費用※原価CD"  , "売価_D_O交換費用※単価"
		, "売価_D_OFEE※CD"      , "売価_D_OFEE※通貨CD"      , "売価_D_OFEE※原価CD"      , "売価_D_OFEE※単価"
		, 売価_CFSCHGCD          , 売価_CFSCHG通貨CD         , 売価_CFSCHG原価CD          , 売価_CFSCHG単価
		, 売価_DRSCD             , 売価_DRS通貨CD            , 売価_DRS原価CD             , 売価_DRS単価
		, 売価_HDCCD             , 売価_HDC通貨CD            , 売価_HDC原価CD             , 売価_HDC単価
		, 売価_搬出料CD          , 売価_搬出料通貨CD          , 売価_搬出料原価CD           , 売価_搬出料単価
		, "売価_EMC※CD"         , "売価_EMC※通貨CD"         , "売価_EMC※原価CD"         , "売価_EMC※単価"
		, 売価_FAF_YAS_EBSCD     , 売価_FAF_YAS_EBS通貨CD    , 売価_FAF_YAS_EBS原価CD     , 売価_FAF_YAS_EBS単価
		, 売価_SPCGCD            , 売価_SPCG通貨CD           , 売価_SPCG原価CD            , 売価_SPCG単価
		, 売価_予備4CD           , 売価_予備4通貨CD           , 売価_予備4原価CD           , 売価_予備4単価
		, 売価_予備5CD           , 売価_予備5通貨CD           , 売価_予備5原価CD           , 売価_予備5単価
		, 売価_予備6CD           , 売価_予備6通貨CD           , 売価_予備6原価CD           , 売価_予備6単価
		, 売価_予備7CD           , 売価_予備7通貨CD           , 売価_予備7原価CD           , 売価_予備7単価
		, 売価_予備8CD           , 売価_予備8通貨CD           , 売価_予備8原価CD           , 売価_予備8単価
		, 売価_予備9CD           , 売価_予備9通貨CD           , 売価_予備9原価CD           , 売価_予備9単価
		, 売価_予備10CD          , 売価_予備10通貨CD          , 売価_予備10原価CD          , 売価_予備10単価
		, 売価_予備11CD          , 売価_予備11通貨CD          , 売価_予備11原価CD          , 売価_予備11単価
		, 売価_TTS通貨CD         , 売価_TTS単価
		, 売価_BASEFREIGHT通貨CD , 売価_BASEFREIGHT単価
		, 売価_GRI通貨CD         , 売価_GRI単価
        --売価更新処理を追加 2025/11/27 Totec-E
      FROM
        (
		  -- 仕入に存在する見積の取得
          SELECT
              MITU.管理No       AS 管理No       , MITU.処理区分             AS 処理区分                                        
            , MITU.成約NO       AS 成約NO       , MITU.成約NO枝番           AS 成約NO枝番          , MITU.成約NO行          AS 成約NO行                                        
            , MITU.貨物区分     AS 貨物区分     , MITU.契約顧客区分         AS 契約顧客区分        , MITU.請求先CD          AS 請求先CD                                        
            , MITU.成約先状況1  AS 成約先状況1  , MITU.成約先状況2          AS 成約先状況2         , MITU.成約先状況3       AS 成約先状況3      
            , MITU.成約先状況4  AS 成約先状況4  , MITU.成約先状況5          AS 成約先状況5         , MITU.成約先状況6       AS 成約先状況6                                        
            , MITU.作業形態CD   AS 作業形態CD   , MITU.荷主CD               AS 荷主CD              , MITU.契約期間開始日    AS 契約期間開始日    , MITU.契約期間終了日    AS 契約期間終了日
            , MITU.発地CD       AS 発地CD       , MITU.船社CD               AS 船社CD              , MITU.ルートCD          AS ルートCD          , MITU.着地CD            AS 着地CD        
/* PPCC表示 20241114 H.Kuriyama-S */
            , SI_SB.Freight区分 AS Freight区分
/* PPCC表示 20241114 H.Kuriyama-E */
            , MITU.請求項目CD   AS 請求項目CD   , MITU.請求項目通貨CD       AS 請求項目通貨CD      , MITU.請求項目単位CD    AS 請求項目単位CD    , MITU.請求項目単価      AS 請求項目単価  
            , MITU.備考         AS 備考         , MITU.運送形態CD           AS 運送形態CD                                                                                  
            , MITU.発地2CD      AS 発地2CD      , MITU.発地2住所            AS 発地2住所           , MITU.着地2CD           AS 着地2CD           , MITU.着地2住所          AS 着地2住所
            , MITU.ChargeCD1    AS ChargeCD1    , MITU.Charge通貨単位CD1    AS Charge通貨単位CD1   , MITU.Charge単位CD1     AS Charge単位CD1     , MITU.Charge単価1        AS Charge単価1
            , MITU.ChargeCD2    AS ChargeCD2    , MITU.Charge通貨単位CD2    AS Charge通貨単位CD2   , MITU.Charge単位CD2     AS Charge単位CD2     , MITU.Charge単価2        AS Charge単価2
            , MITU.ChargeCD3    AS ChargeCD3    , MITU.Charge通貨単位CD3    AS Charge通貨単位CD3   , MITU.Charge単位CD3     AS Charge単位CD3     , MITU.Charge単価3        AS Charge単価3
            , MITU.ChargeCD4    AS ChargeCD4    , MITU.Charge通貨単位CD4    AS Charge通貨単位CD4   , MITU.Charge単位CD4     AS Charge単位CD4     , MITU.Charge単価4        AS Charge単価4
            , MITU.ChargeCD5    AS ChargeCD5    , MITU.Charge通貨単位CD5    AS Charge通貨単位CD5   , MITU.Charge単位CD5     AS Charge単位CD5     , MITU.Charge単価5        AS Charge単価5
            , MITU.ChargeCD6    AS ChargeCD6    , MITU.Charge通貨単位CD6    AS Charge通貨単位CD6   , MITU.Charge単位CD6     AS Charge単位CD6     , MITU.Charge単価6        AS Charge単価6
            , MITU.ChargeCD7    AS ChargeCD7    , MITU.Charge通貨単位CD7    AS Charge通貨単位CD7   , MITU.Charge単位CD7     AS Charge単位CD7     , MITU.Charge単価7        AS Charge単価7
            , MITU.ChargeCD8    AS ChargeCD8    , MITU.Charge通貨単位CD8    AS Charge通貨単位CD8   , MITU.Charge単位CD8     AS Charge単位CD8     , MITU.Charge単価8        AS Charge単価8
            , MITU.ChargeCD9    AS ChargeCD9    , MITU.Charge通貨単位CD9    AS Charge通貨単位CD9   , MITU.Charge単位CD9     AS Charge単位CD9     , MITU.Charge単価9        AS Charge単価9
            , MITU.ChargeCD10   AS ChargeCD10   , MITU.Charge通貨単位CD10   AS Charge通貨単位CD10  , MITU.Charge単位CD10    AS Charge単位CD10    , MITU.Charge単価10       AS Charge単価10
            , MITU.ChargeCD11   AS ChargeCD11   , MITU.Charge通貨単位CD11   AS Charge通貨単位CD11  , MITU.Charge単位CD11    AS Charge単位CD11    , MITU.Charge単価11       AS Charge単価11
            , MITU.ChargeCD12   AS ChargeCD12   , MITU.Charge通貨単位CD12   AS Charge通貨単位CD12  , MITU.Charge単位CD12    AS Charge単位CD12    , MITU.Charge単価12       AS Charge単価12
            , MITU.ChargeCD13   AS ChargeCD13   , MITU.Charge通貨単位CD13   AS Charge通貨単位CD13  , MITU.Charge単位CD13    AS Charge単位CD13    , MITU.Charge単価13       AS Charge単価13
            , MITU.ChargeCD14   AS ChargeCD14   , MITU.Charge通貨単位CD14   AS Charge通貨単位CD14  , MITU.Charge単位CD14    AS Charge単位CD14    , MITU.Charge単価14       AS Charge単価14
            , MITU.ChargeCD15   AS ChargeCD15   , MITU.Charge通貨単位CD15   AS Charge通貨単位CD15  , MITU.Charge単位CD15    AS Charge単位CD15    , MITU.Charge単価15       AS Charge単価15
            , MITU.ChargeCD16   AS ChargeCD16   , MITU.Charge通貨単位CD16   AS Charge通貨単位CD16  , MITU.Charge単位CD16    AS Charge単位CD16    , MITU.Charge単価16       AS Charge単価16
            , MITU.ChargeCD17   AS ChargeCD17   , MITU.Charge通貨単位CD17   AS Charge通貨単位CD17  , MITU.Charge単位CD17    AS Charge単位CD17    , MITU.Charge単価17       AS Charge単価17
            , MITU.ChargeCD18   AS ChargeCD18   , MITU.Charge通貨単位CD18   AS Charge通貨単位CD18  , MITU.Charge単位CD18    AS Charge単位CD18    , MITU.Charge単価18       AS Charge単価18
            , MITU.ChargeCD19   AS ChargeCD19   , MITU.Charge通貨単位CD19   AS Charge通貨単位CD19  , MITU.Charge単位CD19    AS Charge単位CD19    , MITU.Charge単価19       AS Charge単価19
            , MITU.ChargeCD20   AS ChargeCD20   , MITU.Charge通貨単位CD20   AS Charge通貨単位CD20  , MITU.Charge単位CD20    AS Charge単位CD20    , MITU.Charge単価20       AS Charge単価20
            , MITU.TTS通貨CD    AS TTS通貨CD    , MITU.TTS単価              AS TTS単価             , MITU.BaseFreight通貨CD AS BaseFreight通貨CD , MITU.BaseFreight単価    AS BaseFreight単価   
            , MITU.GRI通貨CD    AS GRI通貨CD    , MITU.GRI単価              AS GRI単価             , MITU.FreeTime          AS FreeTime          , MITU.FreeTime備考       AS FreeTime備考      
            , MITU.合計概算     AS 合計概算     , MITU.粗利                 AS 粗利                , MITU.粗利率            AS 粗利率            , MITU.サーチャージ改定日 AS サーチャージ改定日
            , MITU.D_O_CHARGECD AS D_O_CHARGECD , MITU.D_O_CHARGE通貨単位CD AS D_O_CHARGE通貨単位CD, MITU.D_O_CHARGE単位CD  AS D_O_CHARGE単位CD  , MITU.D_O_CHARGE単価     AS D_O_CHARGE単価    
            , MITU.連携状態FLG  AS 連携状態FLG 
            -- 仕入取得
            , SI_SB.請求先CD          AS 仕入_請求先CD         
            , SI_SB.成約先状況1       AS 仕入_成約先状況1       , SI_SB.成約先状況2           AS 仕入_成約先状況2          , SI_SB.成約先状況3           AS 仕入_成約先状況3           
            , SI_SB.成約先状況4       AS 仕入_成約先状況4       , SI_SB.成約先状況5           AS 仕入_成約先状況5          , SI_SB.成約先状況6           AS 仕入_成約先状況6 
            , SI_SB.契約期間開始日    AS 仕入_契約期間開始日    , SI_SB.契約期間終了日        AS 仕入_契約期間終了日                                                              
            , BAIKA.原価項目CD        AS 仕入_原価項目CD        , SI_SB.原価項目通貨CD        AS 仕入_原価項目通貨CD       , SI_SB.原価項目単位CD        AS 仕入_原価項目単位CD        , SI_SB.原価項目単価        AS 仕入_原価項目単価           
            , SI_SB.備考              AS 仕入_備考              , SI_SB.発地CD                AS 仕入_発地CD               , SI_SB.船社CD                AS 仕入_船社CD                , SI_SB.ルートCD            AS 仕入_ルートCD           , SI_SB.着地CD AS 仕入_着地CD 
            , BAIKA.DOCFEECD          AS 仕入_DOCFEECD          , SI_SB.DOCFEE通貨CD          AS 仕入_DOCFEE通貨CD         , SI_SB.DOCFEE原価CD          AS 仕入_DOCFEE原価CD          , SI_SB.DOCFEE単価          AS 仕入_DOCFEE単価         
            , BAIKA.[DOCFEE※CD]      AS [仕入_DOCFEE※CD]      , SI_SB.[DOCFEE※通貨CD]      AS [仕入_DOCFEE※通貨CD]     , SI_SB.[DOCFEE※原価CD]      AS [仕入_DOCFEE※原価CD]      , SI_SB.[DOCFEE※単価]      AS [仕入_DOCFEE※単価]     
            , BAIKA.THCCD             AS 仕入_THCCD             , SI_SB.THC通貨CD             AS 仕入_THC通貨CD            , SI_SB.THC原価CD             AS 仕入_THC原価CD             , SI_SB.THC単価             AS 仕入_THC単価            
            , BAIKA.LSSCD             AS 仕入_LSSCD             , SI_SB.LSS通貨CD             AS 仕入_LSS通貨CD            , SI_SB.LSS原価CD             AS 仕入_LSS原価CD             , SI_SB.LSS単価             AS 仕入_LSS単価            
            , BAIKA.FAFCD             AS 仕入_FAFCD             , SI_SB.FAF通貨CD             AS 仕入_FAF通貨CD            , SI_SB.FAF原価CD             AS 仕入_FAF原価CD             , SI_SB.FAF単価             AS 仕入_FAF単価            
            , BAIKA.YASCD             AS 仕入_YASCD             , SI_SB.YAS通貨CD             AS 仕入_YAS通貨CD            , SI_SB.YAS原価CD             AS 仕入_YAS原価CD             , SI_SB.YAS単価             AS 仕入_YAS単価            
            , BAIKA.EBSCD             AS 仕入_EBSCD             , SI_SB.EBS通貨CD             AS 仕入_EBS通貨CD            , SI_SB.EBS原価CD             AS 仕入_EBS原価CD             , SI_SB.EBS単価             AS 仕入_EBS単価            
            , BAIKA.CICCD             AS 仕入_CICCD             , SI_SB.CIC通貨CD             AS 仕入_CIC通貨CD            , SI_SB.CIC原価CD             AS 仕入_CIC原価CD             , SI_SB.CIC単価             AS 仕入_CIC単価            
            , BAIKA.EMCCD             AS 仕入_EMCCD             , SI_SB.EMC通貨CD             AS 仕入_EMC通貨CD            , SI_SB.EMC原価CD             AS 仕入_EMC原価CD             , SI_SB.EMC単価             AS 仕入_EMC単価            
            , BAIKA.PCSCD             AS 仕入_PCSCD             , SI_SB.PCS通貨CD             AS 仕入_PCS通貨CD            , SI_SB.PCS原価CD             AS 仕入_PCS原価CD             , SI_SB.PCS単価             AS 仕入_PCS単価            
            , BAIKA.OBSCD             AS 仕入_OBSCD             , SI_SB.OBS通貨CD             AS 仕入_OBS通貨CD            , SI_SB.OBS原価CD             AS 仕入_OBS原価CD             , SI_SB.OBS単価             AS 仕入_OBS単価            
            , BAIKA.PSFCD             AS 仕入_PSFCD             , SI_SB.PSF通貨CD             AS 仕入_PSF通貨CD            , SI_SB.PSF原価CD             AS 仕入_PSF原価CD             , SI_SB.PSF単価             AS 仕入_PSF単価            
            , BAIKA.PSSCD             AS 仕入_PSSCD             , SI_SB.PSS通貨CD             AS 仕入_PSS通貨CD            , SI_SB.PSS原価CD             AS 仕入_PSS原価CD             , SI_SB.PSS単価             AS 仕入_PSS単価            
            , BAIKA.SEALFEECD         AS 仕入_SEALFEECD         , SI_SB.SEALFEE通貨CD         AS 仕入_SEALFEE通貨CD        , SI_SB.SEALFEE原価CD         AS 仕入_SEALFEE原価CD         , SI_SB.SEALFEE単価         AS 仕入_SEALFEE単価        
            , BAIKA.CMLCD             AS 仕入_CMLCD             , SI_SB.CML通貨CD             AS 仕入_CML通貨CD            , SI_SB.CML原価CD             AS 仕入_CML原価CD             , SI_SB.CML単価             AS 仕入_CML単価            
            , BAIKA.AMSCD             AS 仕入_AMSCD             , SI_SB.AMS通貨CD             AS 仕入_AMS通貨CD            , SI_SB.AMS原価CD             AS 仕入_AMS原価CD             , SI_SB.AMS単価             AS 仕入_AMS単価            
            , BAIKA.EFFCD             AS 仕入_EFFCD             , SI_SB.EFF通貨CD             AS 仕入_EFF通貨CD            , SI_SB.EFF原価CD             AS 仕入_EFF原価CD             , SI_SB.EFF単価             AS 仕入_EFF単価            
            , BAIKA.CAFCD             AS 仕入_CAFCD             , SI_SB.CAF通貨CD             AS 仕入_CAF通貨CD            , SI_SB.CAF原価CD             AS 仕入_CAF原価CD             , SI_SB.CAF単価             AS 仕入_CAF単価            
            , BAIKA.CRCCD             AS 仕入_CRCCD             , SI_SB.CRC通貨CD             AS 仕入_CRC通貨CD            , SI_SB.CRC原価CD             AS 仕入_CRC原価CD             , SI_SB.CRC単価             AS 仕入_CRC単価            
            , BAIKA.T_SCD             AS 仕入_T_SCD             , SI_SB.T_S通貨CD             AS 仕入_T_S通貨CD            , SI_SB.T_S原価CD             AS 仕入_T_S原価CD             , SI_SB.T_S単価             AS 仕入_T_S単価            
            , BAIKA.ADDITIONALCD      AS 仕入_ADDITIONALCD      , SI_SB.ADDITIONAL通貨CD      AS 仕入_ADDITIONAL通貨CD     , SI_SB.ADDITIONAL原価CD      AS 仕入_ADDITIONAL原価CD      , SI_SB.ADDITIONAL単価      AS 仕入_ADDITIONAL単価     
            , BAIKA.HDSCD             AS 仕入_HDSCD             , SI_SB.HDS通貨CD             AS 仕入_HDS通貨CD            , SI_SB.HDS原価CD             AS 仕入_HDS原価CD             , SI_SB.HDS単価             AS 仕入_HDS単価            
            , BAIKA.[D_O交換費用※CD] AS [仕入_D_O交換費用※CD] , SI_SB.[D_O交換費用※通貨CD] AS [仕入_D_O交換費用※通貨CD], SI_SB.[D_O交換費用※原価CD] AS [仕入_D_O交換費用※原価CD] , SI_SB.[D_O交換費用※単価] AS [仕入_D_O交換費用※単価]
            , BAIKA.[EMC※CD]         AS [仕入_EMC※CD]         , SI_SB.[EMC※通貨CD]         AS [仕入_EMC※通貨CD]        , SI_SB.[EMC※原価CD]         AS [仕入_EMC※原価CD]         , SI_SB.[EMC※単価]         AS [仕入_EMC※単価]        
            , BAIKA.FAF_YAS_EBSCD     AS 仕入_FAF_YAS_EBSCD     , SI_SB.FAF_YAS_EBS通貨CD     AS 仕入_FAF_YAS_EBS通貨CD    , SI_SB.FAF_YAS_EBS原価CD     AS 仕入_FAF_YAS_EBS原価CD     , SI_SB.FAF_YAS_EBS単価     AS 仕入_FAF_YAS_EBS単価    
            , BAIKA.SPCGCD           AS 仕入_SPCGCD           , SI_SB.SPCG通貨CD           AS 仕入_SPCG通貨CD          , SI_SB.SPCG原価CD           AS 仕入_SPCG原価CD           , SI_SB.SPCG単価           AS 仕入_SPCG単価          
            , BAIKA.予備4CD           AS 仕入_予備4CD           , SI_SB.予備4通貨CD           AS 仕入_予備4通貨CD          , SI_SB.予備4原価CD           AS 仕入_予備4原価CD           , SI_SB.予備4単価           AS 仕入_予備4単価          
            , BAIKA.予備5CD           AS 仕入_予備5CD           , SI_SB.予備5通貨CD           AS 仕入_予備5通貨CD          , SI_SB.予備5原価CD           AS 仕入_予備5原価CD           , SI_SB.予備5単価           AS 仕入_予備5単価          
            , BAIKA.予備6CD           AS 仕入_予備6CD           , SI_SB.予備6通貨CD           AS 仕入_予備6通貨CD          , SI_SB.予備6原価CD           AS 仕入_予備6原価CD           , SI_SB.予備6単価           AS 仕入_予備6単価          
            , BAIKA.予備7CD           AS 仕入_予備7CD           , SI_SB.予備7通貨CD           AS 仕入_予備7通貨CD          , SI_SB.予備7原価CD           AS 仕入_予備7原価CD           , SI_SB.予備7単価           AS 仕入_予備7単価          
            , BAIKA.予備8CD           AS 仕入_予備8CD           , SI_SB.予備8通貨CD           AS 仕入_予備8通貨CD          , SI_SB.予備8原価CD           AS 仕入_予備8原価CD           , SI_SB.予備8単価           AS 仕入_予備8単価          
            , BAIKA.予備9CD           AS 仕入_予備9CD           , SI_SB.予備9通貨CD           AS 仕入_予備9通貨CD          , SI_SB.予備9原価CD           AS 仕入_予備9原価CD           , SI_SB.予備9単価           AS 仕入_予備9単価          
            , BAIKA.予備10CD          AS 仕入_予備10CD          , SI_SB.予備10通貨CD          AS 仕入_予備10通貨CD         , SI_SB.予備10原価CD          AS 仕入_予備10原価CD          , SI_SB.予備10単価          AS 仕入_予備10単価         
            , BAIKA.予備11CD          AS 仕入_予備11CD          , SI_SB.予備11通貨CD          AS 仕入_予備11通貨CD         , SI_SB.予備11原価CD          AS 仕入_予備11原価CD          , SI_SB.予備11単価          AS 仕入_予備11単価         
            , SI_SB.FreeTime          AS 仕入_FreeTime          , SI_SB.FreeTime備考          AS 仕入_FreeTime備考         , SI_SB.外貨合計              AS 仕入_外貨合計              , SI_SB.円合計              AS 仕入_円合計             
			--売価更新処理を追加 2025/11/27 Totec-S　※比較元変更（売価⇒仕入）
			-- 売価情報
			, NULL          AS 売価_DOCFEECD         , SI_SB.DOCFEE通貨CD          AS 売価_DOCFEE通貨CD        , SI_SB.DOCFEE原価CD          AS 売価_DOCFEE原価CD          , SI_SB.DOCFEE単価         AS 売価_DOCFEE単価
			, NULL			AS "売価_DOCFEE※CD"     , SI_SB.[DOCFEE※通貨CD]       AS "売価_DOCFEE※通貨CD"    , SI_SB.[DOCFEE※原価CD]      AS "売価_DOCFEE※原価CD"      , SI_SB.[DOCFEE※単価]     AS "売価_DOCFEE※単価"
            , NULL          AS 売価_THCCD            , SI_SB.THC通貨CD             AS 売価_THC通貨CD           , SI_SB.THC原価CD             AS 売価_THC原価CD             , SI_SB.THC単価            AS 売価_THC単価
            , NULL          AS 売価_LSSCD            , SI_SB.LSS通貨CD             AS 売価_LSS通貨CD           , SI_SB.LSS原価CD             AS 売価_LSS原価CD             , SI_SB.LSS単価            AS 売価_LSS単価
            , NULL          AS 売価_FAFCD            , SI_SB.FAF通貨CD             AS 売価_FAF通貨CD           , SI_SB.FAF原価CD             AS 売価_FAF原価CD             , SI_SB.FAF単価            AS 売価_FAF単価
            , NULL          AS 売価_YASCD            , SI_SB.YAS通貨CD             AS 売価_YAS通貨CD           , SI_SB.YAS原価CD             AS 売価_YAS原価CD             , SI_SB.YAS単価            AS 売価_YAS単価
            , NULL          AS 売価_EBSCD            , SI_SB.EBS通貨CD             AS 売価_EBS通貨CD           , SI_SB.EBS原価CD             AS 売価_EBS原価CD             , SI_SB.EBS単価            AS 売価_EBS単価
            , NULL          AS 売価_CICCD            , SI_SB.CIC通貨CD             AS 売価_CIC通貨CD           , SI_SB.CIC原価CD             AS 売価_CIC原価CD             , SI_SB.CIC単価            AS 売価_CIC単価
            , NULL          AS 売価_EMCCD            , SI_SB.EMC通貨CD             AS 売価_EMC通貨CD           , SI_SB.EMC原価CD             AS 売価_EMC原価CD             , SI_SB.EMC単価            AS 売価_EMC単価
            , NULL          AS 売価_PCSCD            , SI_SB.PCS通貨CD             AS 売価_PCS通貨CD           , SI_SB.PCS原価CD             AS 売価_PCS原価CD             , SI_SB.PCS単価            AS 売価_PCS単価
            , NULL          AS 売価_OBSCD            , SI_SB.OBS通貨CD             AS 売価_OBS通貨CD           , SI_SB.OBS原価CD             AS 売価_OBS原価CD             , SI_SB.OBS単価            AS 売価_OBS単価
            , NULL          AS 売価_PSFCD            , SI_SB.PSF通貨CD             AS 売価_PSF通貨CD           , SI_SB.PSF原価CD             AS 売価_PSF原価CD             , SI_SB.PSF単価            AS 売価_PSF単価
            , NULL          AS 売価_PSSCD            , SI_SB.PSS通貨CD             AS 売価_PSS通貨CD           , SI_SB.PSS原価CD             AS 売価_PSS原価CD             , SI_SB.PSS単価            AS 売価_PSS単価
            , NULL			AS 売価_SEALFEECD        , SI_SB.SEALFEE通貨CD         AS 売価_SEALFEE通貨CD       , SI_SB.SEALFEE原価CD         AS 売価_SEALFEE原価CD         , SI_SB.SEALFEE単価        AS 売価_SEALFEE単価
            , NULL          AS 売価_CMLCD            , SI_SB.CML通貨CD             AS 売価_CML通貨CD           , SI_SB.CML原価CD             AS 売価_CML原価CD             , SI_SB.CML単価            AS 売価_CML単価
            , NULL          AS 売価_AMSCD            , SI_SB.AMS通貨CD             AS 売価_AMS通貨CD           , SI_SB.AMS原価CD             AS 売価_AMS原価CD             , SI_SB.AMS単価            AS 売価_AMS単価
            , NULL          AS 売価_EFFCD            , SI_SB.EFF通貨CD             AS 売価_EFF通貨CD           , SI_SB.EFF原価CD             AS 売価_EFF原価CD             , SI_SB.EFF単価            AS 売価_EFF単価
            , NULL          AS 売価_CAFCD            , SI_SB.CAF通貨CD             AS 売価_CAF通貨CD           , SI_SB.CAF原価CD             AS 売価_CAF原価CD             , SI_SB.CAF単価            AS 売価_CAF単価
            , NULL          AS 売価_CRCCD            , SI_SB.CRC通貨CD             AS 売価_CRC通貨CD           , SI_SB.CRC原価CD             AS 売価_CRC原価CD             , SI_SB.CRC単価            AS 売価_CRC単価
            , NULL          AS 売価_T_SCD            , SI_SB.T_S通貨CD             AS 売価_T_S通貨CD           , SI_SB.T_S原価CD             AS 売価_T_S原価CD             , SI_SB.T_S単価            AS 売価_T_S単価
            , NULL			AS 売価_ADDITIONALCD     , SI_SB.ADDITIONAL通貨CD      AS 売価_ADDITIONAL通貨CD    , SI_SB.ADDITIONAL原価CD      AS 売価_ADDITIONAL原価CD      , SI_SB.ADDITIONAL単価     AS 売価_ADDITIONAL単価
            , NULL          AS 売価_HDSCD            , SI_SB.HDS通貨CD             AS 売価_HDS通貨CD           , SI_SB.HDS原価CD             AS 売価_HDS原価CD             , SI_SB.HDS単価            AS 売価_HDS単価
			, NULL			AS "売価_D_O交換費用※CD" , SI_SB.[D_O交換費用※通貨CD]  AS "売価_D_O交換費用※通貨CD"  , SI_SB.[D_O交換費用※原価CD] AS "売価_D_O交換費用※原価CD"  , SI_SB.[D_O交換費用※単価] AS "売価_D_O交換費用※単価"
			, NULL			AS "売価_D_OFEE※CD"      , SI_SB.[D_OFEE※通貨CD]      AS "売価_D_OFEE※通貨CD"    , SI_SB.[D_OFEE※原価CD]      AS "売価_D_OFEE※原価CD"      , SI_SB.[D_OFEE※単価]     AS "売価_D_OFEE※単価"
			, NULL          AS 売価_CFSCHGCD         , SI_SB.CFSCHG通貨CD          AS 売価_CFSCHG通貨CD        , SI_SB.CFSCHG原価CD          AS 売価_CFSCHG原価CD          , SI_SB.CFSCHG単価         AS 売価_CFSCHG単価
			, NULL          AS 売価_DRSCD            , SI_SB.DRS通貨CD             AS 売価_DRS通貨CD           , SI_SB.DRS原価CD             AS 売価_DRS原価CD             , SI_SB.DRS単価            AS 売価_DRS単価
			, NULL          AS 売価_HDCCD            , SI_SB.HDC通貨CD             AS 売価_HDC通貨CD           , SI_SB.HDC原価CD             AS 売価_HDC原価CD             , SI_SB.HDC単価            AS 売価_HDC単価
			, NULL          AS 売価_搬出料CD          , SI_SB.搬出料通貨CD           AS 売価_搬出料通貨CD        , SI_SB.搬出料原価CD           AS 売価_搬出料原価CD          , SI_SB.搬出料単価          AS 売価_搬出料単価
			, NULL          AS "売価_EMC※CD"        , SI_SB.[EMC※通貨CD]          AS "売価_EMC※通貨CD"       , SI_SB.[EMC※原価CD]         AS "売価_EMC※原価CD"         , SI_SB.[EMC※単価]        AS "売価_EMC※単価"
			, NULL			AS 売価_FAF_YAS_EBSCD    , SI_SB.FAF_YAS_EBS通貨CD     AS 売価_FAF_YAS_EBS通貨CD   , SI_SB.FAF_YAS_EBS原価CD     AS 売価_FAF_YAS_EBS原価CD, SI_SB.FAF_YAS_EBS単価         AS 売価_FAF_YAS_EBS単価
			, NULL          AS 売価_SPCGCD           , SI_SB.SPCG通貨CD            AS 売価_SPCG通貨CD          , SI_SB.SPCG原価CD            AS 売価_SPCG原価CD            , SI_SB.SPCG単価           AS 売価_SPCG単価
			, NULL          AS 売価_予備4CD           , SI_SB.予備4通貨CD           AS 売価_予備4通貨CD         , SI_SB.予備4原価CD           AS 売価_予備4原価CD            , SI_SB.予備4単価          AS 売価_予備4単価
			, NULL          AS 売価_予備5CD           , SI_SB.予備5通貨CD           AS 売価_予備5通貨CD         , SI_SB.予備5原価CD           AS 売価_予備5原価CD            , SI_SB.予備5単価          AS 売価_予備5単価
			, NULL          AS 売価_予備6CD           , SI_SB.予備6通貨CD           AS 売価_予備6通貨CD         , SI_SB.予備6原価CD           AS 売価_予備6原価CD            , SI_SB.予備6単価          AS 売価_予備6単価
			, NULL          AS 売価_予備7CD           , SI_SB.予備7通貨CD           AS 売価_予備7通貨CD         , SI_SB.予備7原価CD           AS 売価_予備7原価CD            , SI_SB.予備7単価          AS 売価_予備7単価
			, NULL          AS 売価_予備8CD           , SI_SB.予備8通貨CD           AS 売価_予備8通貨CD         , SI_SB.予備8原価CD           AS 売価_予備8原価CD            , SI_SB.予備8単価          AS 売価_予備8単価
			, NULL          AS 売価_予備9CD           , SI_SB.予備9通貨CD           AS 売価_予備9通貨CD         , SI_SB.予備9原価CD           AS 売価_予備9原価CD            , SI_SB.予備9単価          AS 売価_予備9単価
			, NULL          AS 売価_予備10CD          , SI_SB.予備10通貨CD          AS 売価_予備10通貨CD        , SI_SB.予備10原価CD          AS 売価_予備10原価CD           , SI_SB.予備10単価         AS 売価_予備10単価
			, NULL          AS 売価_予備11CD          , SI_SB.予備11通貨CD          AS 売価_予備11通貨CD        , SI_SB.予備11原価CD          AS 売価_予備11原価CD           , SI_SB.予備11単価         AS 売価_予備11単価
			, NULL          AS 売価_TTS通貨CD         , 0			                AS 売価_TTS単価
			, NULL			AS 売価_BASEFREIGHT通貨CD , 0					        AS 売価_BASEFREIGHT単価
			, NULL          AS 売価_GRI通貨CD         , SI_SB.原価項目単価	        AS 売価_GRI単価
			--売価更新処理を追加 2025/11/27 Totec-E	　※比較元変更（売価⇒仕入）
          FROM
            T_見積明細情報 MITU
            INNER JOIN T_仕入SB連携情報 SI_SB
              ON MITU.管理NO = SI_SB.管理NO
            INNER JOIN T_売価情報 BAIKA
              ON MITU.管理NO = BAIKA.管理NO
          WHERE
            MITU.見積NO = @in_mitumori_no
         
          UNION ALL
          -- 仕入に存在しない見積の取得
          SELECT
              MITU.管理No       AS 管理No       , MITU.処理区分             AS 処理区分                                        
            , MITU.成約NO       AS 成約NO       , MITU.成約NO枝番           AS 成約NO枝番          , MITU.成約NO行          AS 成約NO行                                        
            , MITU.貨物区分     AS 貨物区分     , MITU.契約顧客区分         AS 契約顧客区分        , MITU.請求先CD          AS 請求先CD                                        
            , MITU.成約先状況1  AS 成約先状況1  , MITU.成約先状況2          AS 成約先状況2         , MITU.成約先状況3       AS 成約先状況3      
            , MITU.成約先状況4  AS 成約先状況4  , MITU.成約先状況5          AS 成約先状況5         , MITU.成約先状況6       AS 成約先状況6                                        
            , MITU.作業形態CD   AS 作業形態CD   , MITU.荷主CD               AS 荷主CD              , MITU.契約期間開始日    AS 契約期間開始日     , MITU.契約期間終了日    AS 契約期間終了日
            , MITU.発地CD       AS 発地CD       , MITU.船社CD               AS 船社CD              , MITU.ルートCD          AS ルートCD           , MITU.着地CD            AS 着地CD        
/* PPCC表示 20241114 H.Kuriyama-S */
            , NULL              AS Freight区分
/* PPCC表示 20241114 H.Kuriyama-E */
            , MITU.請求項目CD   AS 請求項目CD   , MITU.請求項目通貨CD       AS 請求項目通貨CD      , MITU.請求項目単位CD    AS 請求項目単位CD     , MITU.請求項目単価      AS 請求項目単価  
            , MITU.備考         AS 備考         , MITU.運送形態CD           AS 運送形態CD                                                                                  
            , MITU.発地2CD      AS 発地2CD      , MITU.発地2住所            AS 発地2住所           , MITU.着地2CD           AS 着地2CD           , MITU.着地2住所          AS 着地2住所
            , MITU.ChargeCD1    AS ChargeCD1    , MITU.Charge通貨単位CD1    AS Charge通貨単位CD1   , MITU.Charge単位CD1     AS Charge単位CD1     , MITU.Charge単価1        AS Charge単価1
            , MITU.ChargeCD2    AS ChargeCD2    , MITU.Charge通貨単位CD2    AS Charge通貨単位CD2   , MITU.Charge単位CD2     AS Charge単位CD2     , MITU.Charge単価2        AS Charge単価2
            , MITU.ChargeCD3    AS ChargeCD3    , MITU.Charge通貨単位CD3    AS Charge通貨単位CD3   , MITU.Charge単位CD3     AS Charge単位CD3     , MITU.Charge単価3        AS Charge単価3
            , MITU.ChargeCD4    AS ChargeCD4    , MITU.Charge通貨単位CD4    AS Charge通貨単位CD4   , MITU.Charge単位CD4     AS Charge単位CD4     , MITU.Charge単価4        AS Charge単価4
            , MITU.ChargeCD5    AS ChargeCD5    , MITU.Charge通貨単位CD5    AS Charge通貨単位CD5   , MITU.Charge単位CD5     AS Charge単位CD5     , MITU.Charge単価5        AS Charge単価5
            , MITU.ChargeCD6    AS ChargeCD6    , MITU.Charge通貨単位CD6    AS Charge通貨単位CD6   , MITU.Charge単位CD6     AS Charge単位CD6     , MITU.Charge単価6        AS Charge単価6
            , MITU.ChargeCD7    AS ChargeCD7    , MITU.Charge通貨単位CD7    AS Charge通貨単位CD7   , MITU.Charge単位CD7     AS Charge単位CD7     , MITU.Charge単価7        AS Charge単価7
            , MITU.ChargeCD8    AS ChargeCD8    , MITU.Charge通貨単位CD8    AS Charge通貨単位CD8   , MITU.Charge単位CD8     AS Charge単位CD8     , MITU.Charge単価8        AS Charge単価8
            , MITU.ChargeCD9    AS ChargeCD9    , MITU.Charge通貨単位CD9    AS Charge通貨単位CD9   , MITU.Charge単位CD9     AS Charge単位CD9     , MITU.Charge単価9        AS Charge単価9
            , MITU.ChargeCD10   AS ChargeCD10   , MITU.Charge通貨単位CD10   AS Charge通貨単位CD10  , MITU.Charge単位CD10    AS Charge単位CD10    , MITU.Charge単価10       AS Charge単価10
            , MITU.ChargeCD11   AS ChargeCD11   , MITU.Charge通貨単位CD11   AS Charge通貨単位CD11  , MITU.Charge単位CD11    AS Charge単位CD11    , MITU.Charge単価11       AS Charge単価11
            , MITU.ChargeCD12   AS ChargeCD12   , MITU.Charge通貨単位CD12   AS Charge通貨単位CD12  , MITU.Charge単位CD12    AS Charge単位CD12    , MITU.Charge単価12       AS Charge単価12
            , MITU.ChargeCD13   AS ChargeCD13   , MITU.Charge通貨単位CD13   AS Charge通貨単位CD13  , MITU.Charge単位CD13    AS Charge単位CD13    , MITU.Charge単価13       AS Charge単価13
            , MITU.ChargeCD14   AS ChargeCD14   , MITU.Charge通貨単位CD14   AS Charge通貨単位CD14  , MITU.Charge単位CD14    AS Charge単位CD14    , MITU.Charge単価14       AS Charge単価14
            , MITU.ChargeCD15   AS ChargeCD15   , MITU.Charge通貨単位CD15   AS Charge通貨単位CD15  , MITU.Charge単位CD15    AS Charge単位CD15    , MITU.Charge単価15       AS Charge単価15
            , MITU.ChargeCD16   AS ChargeCD16   , MITU.Charge通貨単位CD16   AS Charge通貨単位CD16  , MITU.Charge単位CD16    AS Charge単位CD16    , MITU.Charge単価16       AS Charge単価16
            , MITU.ChargeCD17   AS ChargeCD17   , MITU.Charge通貨単位CD17   AS Charge通貨単位CD17  , MITU.Charge単位CD17    AS Charge単位CD17    , MITU.Charge単価17       AS Charge単価17
            , MITU.ChargeCD18   AS ChargeCD18   , MITU.Charge通貨単位CD18   AS Charge通貨単位CD18  , MITU.Charge単位CD18    AS Charge単位CD18    , MITU.Charge単価18       AS Charge単価18
            , MITU.ChargeCD19   AS ChargeCD19   , MITU.Charge通貨単位CD19   AS Charge通貨単位CD19  , MITU.Charge単位CD19    AS Charge単位CD19    , MITU.Charge単価19       AS Charge単価19
            , MITU.ChargeCD20   AS ChargeCD20   , MITU.Charge通貨単位CD20   AS Charge通貨単位CD20  , MITU.Charge単位CD20    AS Charge単位CD20    , MITU.Charge単価20       AS Charge単価20
            , MITU.TTS通貨CD    AS TTS通貨CD    , MITU.TTS単価              AS TTS単価             , MITU.BaseFreight通貨CD AS BaseFreight通貨CD , MITU.BaseFreight単価    AS BaseFreight単価   
            , MITU.GRI通貨CD    AS GRI通貨CD    , MITU.GRI単価              AS GRI単価             , MITU.FreeTime          AS FreeTime          , MITU.FreeTime備考       AS FreeTime備考      
            , MITU.合計概算     AS 合計概算     , MITU.粗利                 AS 粗利                , MITU.粗利率            AS 粗利率            , MITU.サーチャージ改定日 AS サーチャージ改定日
            , MITU.D_O_CHARGECD AS D_O_CHARGECD , MITU.D_O_CHARGE通貨単位CD AS D_O_CHARGE通貨単位CD, MITU.D_O_CHARGE単位CD  AS D_O_CHARGE単位CD  , MITU.D_O_CHARGE単価     AS D_O_CHARGE単価    
            , MITU.連携状態FLG  AS 連携状態FLG 
            -- 仕入データの取得

            --2023/10/13 仕入の請求先にはnull をセットUpd Nomoto-S
--            , MITU.請求先CD       AS 仕入_請求先CD      
            , NULL 
            --2023/10/13 仕入の請求先にはnull をセットUpd Nomoto-E

            , MITU.成約先状況1    AS 仕入_成約先状況1   , MITU.成約先状況2     AS 仕入_成約先状況2    , MITU.成約先状況3    AS 仕入_成約先状況3   
            , MITU.成約先状況4    AS 仕入_成約先状況4   , MITU.成約先状況5     AS 仕入_成約先状況5    , MITU.成約先状況6    AS 仕入_成約先状況6 
            , MITU.契約期間開始日 AS 仕入_契約期間開始日, MITU.契約期間終了日  AS 仕入_契約期間終了日                                             
            , MITU.請求項目CD 　　AS 仕入_原価項目CD    , NULL  AS 仕入_原価項目通貨CD       ,MITU.請求項目単位CD AS 仕入_原価項目単位CD          , NULL   AS 仕入_原価項目単価
           , NULL AS 仕入_備考              , MITU.発地CD          AS 仕入_発地CD, MITU.船社CD         AS 仕入_船社    , MITU.ルートCD       AS 仕入_ルートCD     , MITU.着地CD AS 仕入_着地CD
            , NULL AS 仕入_DOCFEECD          , NULL AS 仕入_DOCFEE通貨CD         , NULL AS 仕入_DOCFEE原価CD          , NULL AS 仕入_DOCFEE単価         
            , NULL AS [仕入_DOCFEE※CD]      , NULL AS [仕入_DOCFEE※通貨CD]     , NULL AS [仕入_DOCFEE※原価CD]      , NULL AS [仕入_DOCFEE※単価]     
            , NULL AS 仕入_THCCD             , NULL AS 仕入_THC通貨CD            , NULL AS 仕入_THC原価CD             , NULL AS 仕入_THC単価            
            , NULL AS 仕入_LSSCD             , NULL AS 仕入_LSS通貨CD            , NULL AS 仕入_LSS原価CD             , NULL AS 仕入_LSS単価            
            , NULL AS 仕入_FAFCD             , NULL AS 仕入_FAF通貨CD            , NULL AS 仕入_FAF原価CD             , NULL AS 仕入_FAF単価            
            , NULL AS 仕入_YASCD             , NULL AS 仕入_YAS通貨CD            , NULL AS 仕入_YAS原価CD             , NULL AS 仕入_YAS単価            
            , NULL AS 仕入_EBSCD             , NULL AS 仕入_EBS通貨CD            , NULL AS 仕入_EBS原価CD             , NULL AS 仕入_EBS単価            
            , NULL AS 仕入_CICCD             , NULL AS 仕入_CIC通貨CD            , NULL AS 仕入_CIC原価CD             , NULL AS 仕入_CIC単価            
            , NULL AS 仕入_EMCCD             , NULL AS 仕入_EMC通貨CD            , NULL AS 仕入_EMC原価CD             , NULL AS 仕入_EMC単価            
            , NULL AS 仕入_PCSCD             , NULL AS 仕入_PCS通貨CD            , NULL AS 仕入_PCS原価CD             , NULL AS 仕入_PCS単価            
            , NULL AS 仕入_OBSCD             , NULL AS 仕入_OBS通貨CD            , NULL AS 仕入_OBS原価CD             , NULL AS 仕入_OBS単価            
            , NULL AS 仕入_PSFCD             , NULL AS 仕入_PSF通貨CD            , NULL AS 仕入_PSF原価CD             , NULL AS 仕入_PSF単価            
            , NULL AS 仕入_PSSCD             , NULL AS 仕入_PSS通貨CD            , NULL AS 仕入_PSS原価CD             , NULL AS 仕入_PSS単価            
            , NULL AS 仕入_SEALFEECD         , NULL AS 仕入_SEALFEE通貨CD        , NULL AS 仕入_SEALFEE原価CD         , NULL AS 仕入_SEALFEE単価        
            , NULL AS 仕入_CMLCD             , NULL AS 仕入_CML通貨CD            , NULL AS 仕入_CML原価CD             , NULL AS 仕入_CML単価            
            , NULL AS 仕入_AMSCD             , NULL AS 仕入_AMS通貨CD            , NULL AS 仕入_AMS原価CD             , NULL AS 仕入_AMS単価            
            , NULL AS 仕入_EFFCD             , NULL AS 仕入_EFF通貨CD            , NULL AS 仕入_EFF原価CD             , NULL AS 仕入_EFF単価            
            , NULL AS 仕入_CAFCD             , NULL AS 仕入_CAF通貨CD            , NULL AS 仕入_CAF原価CD             , NULL AS 仕入_CAF単価            
            , NULL AS 仕入_CRCCD             , NULL AS 仕入_CRC通貨CD            , NULL AS 仕入_CRC原価CD             , NULL AS 仕入_CRC単価            
            , NULL AS 仕入_T_SCD             , NULL AS 仕入_T_S通貨CD            , NULL AS 仕入_T_S原価CD             , NULL AS 仕入_T_S単価            
            , NULL AS 仕入_ADDITIONALCD      , NULL AS 仕入_ADDITIONAL通貨CD     , NULL AS 仕入_ADDITIONAL原価CD      , NULL AS 仕入_ADDITIONAL単価     
            , NULL AS 仕入_HDSCD             , NULL AS 仕入_HDS通貨CD            , NULL AS 仕入_HDS原価CD             , NULL AS 仕入_HDS単価            
            , NULL AS [仕入_D_O交換費用※CD] , NULL AS [仕入_D_O交換費用※通貨CD], NULL AS [仕入_D_O交換費用※原価CD] , NULL AS [仕入_D_O交換費用※単価]
            , NULL AS [仕入_EMC※CD]         , NULL AS [仕入_EMC※通貨CD]        , NULL AS [仕入_EMC※原価CD]         , NULL AS [仕入_EMC※単価]        
            , NULL AS 仕入_FAF_YAS_EBSCD     , NULL AS 仕入_FAF_YAS_EBS通貨CD    , NULL AS 仕入_FAF_YAS_EBS原価CD     , NULL AS 仕入_FAF_YAS_EBS単価    
            , NULL AS 仕入_SPCGCD           , NULL AS 仕入_SPCG通貨CD          , NULL AS 仕入_SPCG原価CD           , NULL AS 仕入_SPCG単価          
            , NULL AS 仕入_予備4CD           , NULL AS 仕入_予備4通貨CD          , NULL AS 仕入_予備4原価CD           , NULL AS 仕入_予備4単価          
            , NULL AS 仕入_予備5CD           , NULL AS 仕入_予備5通貨CD          , NULL AS 仕入_予備5原価CD           , NULL AS 仕入_予備5単価          
            , NULL AS 仕入_予備6CD           , NULL AS 仕入_予備6通貨CD          , NULL AS 仕入_予備6原価CD           , NULL AS 仕入_予備6単価          
            , NULL AS 仕入_予備7CD           , NULL AS 仕入_予備7通貨CD          , NULL AS 仕入_予備7原価CD           , NULL AS 仕入_予備7単価          
            , NULL AS 仕入_予備8CD           , NULL AS 仕入_予備8通貨CD          , NULL AS 仕入_予備8原価CD           , NULL AS 仕入_予備8単価          
            , NULL AS 仕入_予備9CD           , NULL AS 仕入_予備9通貨CD          , NULL AS 仕入_予備9原価CD           , NULL AS 仕入_予備9単価          
            , NULL AS 仕入_予備10CD          , NULL AS 仕入_予備10通貨CD         , NULL AS 仕入_予備10原価CD          , NULL AS 仕入_予備10単価         
            , NULL AS 仕入_予備11CD          , NULL AS 仕入_予備11通貨CD         , NULL AS 仕入_予備11原価CD          , NULL AS 仕入_予備11単価         
            , MITU.FREETIME AS 仕入_FreeTime , NULL AS 仕入_FreeTime備考         , NULL AS 仕入_外貨合計              , NULL AS 仕入_円合計             
			--売価更新処理を追加 2025/11/27 Totec-S　※比較元変更（売価⇒仕入）
			-- 売価情報
			, NULL AS 売価_DOCFEECD          , NULL AS 売価_DOCFEE通貨CD        , NULL AS 売価_DOCFEE原価CD          , NULL AS 売価_DOCFEE単価
			, NULL AS "売価_DOCFEE※CD"      , NULL AS "売価_DOCFEE※通貨CD"    , NULL AS "売価_DOCFEE※原価CD"       , NULL AS "売価_DOCFEE※単価"
            , NULL AS 売価_THCCD             , NULL AS 売価_THC通貨CD           , NULL AS 売価_THC原価CD             , NULL AS 売価_THC単価
            , NULL AS 売価_LSSCD             , NULL AS 売価_LSS通貨CD           , NULL AS 売価_LSS原価CD             , NULL AS 売価_LSS単価
            , NULL AS 売価_FAFCD             , NULL AS 売価_FAF通貨CD           , NULL AS 売価_FAF原価CD             , NULL AS 売価_FAF単価
            , NULL AS 売価_YASCD             , NULL AS 売価_YAS通貨CD           , NULL AS 売価_YAS原価CD             , NULL AS 売価_YAS単価
            , NULL AS 売価_EBSCD             , NULL AS 売価_EBS通貨CD           , NULL AS 売価_EBS原価CD             , NULL AS 売価_EBS単価
            , NULL AS 売価_CICCD             , NULL AS 売価_CIC通貨CD           , NULL AS 売価_CIC原価CD             , NULL AS 売価_CIC単価
            , NULL AS 売価_EMCCD             , NULL AS 売価_EMC通貨CD           , NULL AS 売価_EMC原価CD             , NULL AS 売価_EMC単価
            , NULL AS 売価_PCSCD             , NULL AS 売価_PCS通貨CD           , NULL AS 売価_PCS原価CD             , NULL AS 売価_PCS単価
            , NULL AS 売価_OBSCD             , NULL AS 売価_OBS通貨CD           , NULL AS 売価_OBS原価CD             , NULL AS 売価_OBS単価
			, NULL AS 売価_PSFCD             , NULL AS 売価_PSF通貨CD           , NULL AS 売価_PSF原価CD             , NULL AS 売価_PSF単価
			, NULL AS 売価_PSSCD             , NULL AS 売価_PSS通貨CD           , NULL AS 売価_PSS原価CD             , NULL AS 売価_PSS単価
			, NULL AS 売価_SEALFEECD         , NULL AS 売価_SEALFEE通貨CD       , NULL AS 売価_SEALFEE原価CD         , NULL AS 売価_SEALFEE単価
			, NULL AS 売価_CMLCD             , NULL AS 売価_CML通貨CD           , NULL AS 売価_CML原価CD             , NULL AS 売価_CML単価
			, NULL AS 売価_AMSCD             , NULL AS 売価_AMS通貨CD           , NULL AS 売価_AMS原価CD             , NULL AS 売価_AMS単価
			, NULL AS 売価_EFFCD             , NULL AS 売価_EFF通貨CD           , NULL AS 売価_EFF原価CD             , NULL AS 売価_EFF単価
			, NULL AS 売価_CAFCD             , NULL AS 売価_CAF通貨CD           , NULL AS 売価_CAF原価CD             , NULL AS 売価_CAF単価
			, NULL AS 売価_CRCCD             , NULL AS 売価_CRC通貨CD           , NULL AS 売価_CRC原価CD             , NULL AS 売価_CRC単価
			, NULL AS 売価_T_SCD             , NULL AS 売価_T_S通貨CD           , NULL AS 売価_T_S原価CD             , NULL AS 売価_T_S単価
            , NULL AS 売価_ADDITIONALCD      , NULL AS 売価_ADDITIONAL通貨CD    , NULL AS 売価_ADDITIONAL原価CD      , NULL AS 売価_ADDITIONAL単価 
			, NULL AS 売価_HDSCD             , NULL AS 売価_HDS通貨CD           , NULL AS 売価_HDS原価CD             , NULL AS 売価_HDS単価
			, NULL AS "売価_D_O交換費用※CD"  , NULL AS "売価_D_O交換費用※通貨CD"  , NULL AS "売価_D_O交換費用※原価CD"    , NULL AS "売価_D_O交換費用※単価"
			, NULL AS "売価_D_OFEE※CD"      , NULL AS "売価_D_OFEE※通貨CD"       , NULL AS "売価_D_OFEE※原価CD"        , NULL AS "売価_D_OFEE※単価"
			, NULL AS 売価_CFSCHGCD          , NULL AS 売価_CFSCHG通貨CD        , NULL AS 売価_CFSCHG原価CD          , NULL AS 売価_CFSCHG単価
			, NULL AS 売価_DRSCD             , NULL AS 売価_DRS通貨CD           , NULL AS 売価_DRS原価CD             , NULL AS 売価_DRS単価
			, NULL AS 売価_HDCCD             , NULL AS 売価_HDC通貨CD           , NULL AS 売価_HDC原価CD             , NULL AS 売価_HDC単価
			, NULL AS 売価_搬出料CD           , NULL AS 売価_搬出料通貨CD        , NULL AS 売価_搬出料原価CD           , NULL AS 売価_搬出料単価
			, NULL AS "売価_EMC※CD"         , NULL AS "売価_EMC※通貨CD"        , NULL AS "売価_EMC※原価CD"         , NULL AS "売価_EMC※単価"
			, NULL AS 売価_FAF_YAS_EBSCD     , NULL AS 売価_FAF_YAS_EBS通貨CD   , NULL AS 売価_FAF_YAS_EBS原価CD     , NULL AS 売価_FAF_YAS_EBS単価
			, NULL AS 売価_SPCGCD            , NULL AS 売価_SPCG通貨CD          , NULL AS 売価_SPCG原価CD            , NULL AS 売価_SPCG単価
			, NULL AS 売価_予備4CD           , NULL AS 売価_予備4通貨CD          , NULL AS 売価_予備4原価CD           , NULL AS 売価_予備4単価
			, NULL AS 売価_予備5CD           , NULL AS 売価_予備5通貨CD          , NULL AS 売価_予備5原価CD           , NULL AS 売価_予備5単価
			, NULL AS 売価_予備6CD           , NULL AS 売価_予備6通貨CD          , NULL AS 売価_予備6原価CD           , NULL AS 売価_予備6単価
			, NULL AS 売価_予備7CD           , NULL AS 売価_予備7通貨CD          , NULL AS 売価_予備7原価CD           , NULL AS 売価_予備7単価
			, NULL AS 売価_予備8CD           , NULL AS 売価_予備8通貨CD          , NULL AS 売価_予備8原価CD           , NULL AS 売価_予備8単価
			, NULL AS 売価_予備9CD           , NULL AS 売価_予備9通貨CD          , NULL AS 売価_予備9原価CD           , NULL AS 売価_予備9単価
			, NULL AS 売価_予備10CD          , NULL AS 売価_予備10通貨CD         , NULL AS 売価_予備10原価CD          , NULL AS 売価_予備10単価
			, NULL AS 売価_予備11CD          , NULL AS 売価_予備11通貨CD         , NULL AS 売価_予備11原価CD          , NULL AS 売価_予備11単価
			, NULL AS 売価_TTS通貨CD         , NULL AS 売価_TTS単価
			, NULL AS 売価_BASEFREIGHT通貨CD , NULL AS 売価_BASEFREIGHT単価
			, NULL AS 売価_GRI通貨CD         , NULL AS 売価_GRI単価
			--売価更新処理を追加 2025/11/27 Totec-E　※比較元変更（売価⇒仕入）
              FROM
                T_見積明細情報 MITU
              WHERE
                MITU.見積NO = @in_mitumori_no
                AND NOT EXISTS
                  (
                   SELECT
                     1
                   FROM
                     T_見積明細情報 M
                     INNER JOIN T_仕入SB連携情報 SI_SB
                      ON M.管理NO = SI_SB.管理NO
                     INNER JOIN T_売価情報 BAIKA
                       ON SI_SB.管理NO = BAIKA.管理NO
                   WHERE
                         M.見積NO = @in_mitumori_no
                     AND MITU.管理NO =  SI_SB.管理NO
                  )
        ) A
      ORDER BY
        A.成約NO, A.成約NO行

--set @errmsg = '4'
--EXECUTE [loopback].[TESTSYSTEM].[dbo].[P_INS_T_SYSTEM_LOG] 1 , @errmsg  ,'' ,''
      
    -- カーソルオープン
    OPEN cur;
    -- 先頭レコード読み込み
    FETCH NEXT FROM cur
      INTO
          @管理No, @処理区分
        , @成約NO, @成約NO枝番, @成約NO行
        , @貨物区分, @契約顧客区分, @請求先CD
        , @成約先状況1, @成約先状況2, @成約先状況3
        , @成約先状況4, @成約先状況5, @成約先状況6
        , @作業形態CD, @荷主CD, @契約期間開始日, @契約期間終了日
		, @発地CD, @船社CD, @ルートCD, @着地CD
/* PPCC表示 20241114 H.Kuriyama-S */
        , @Freight区分
/* PPCC表示 20241114 H.Kuriyama-E */
        , @請求項目CD, @請求項目通貨CD, @請求項目単位CD, @請求項目単価
        , @備考, @運送形態CD
        , @発地2CD, @発地2住所, @着地2CD, @着地2住所
        , @ChargeCD1, @Charge通貨単位CD1, @Charge単位CD1, @Charge単価1
        , @ChargeCD2, @Charge通貨単位CD2, @Charge単位CD2, @Charge単価2
        , @ChargeCD3, @Charge通貨単位CD3, @Charge単位CD3, @Charge単価3
        , @ChargeCD4, @Charge通貨単位CD4, @Charge単位CD4, @Charge単価4
        , @ChargeCD5, @Charge通貨単位CD5, @Charge単位CD5, @Charge単価5
        , @ChargeCD6, @Charge通貨単位CD6, @Charge単位CD6, @Charge単価6
        , @ChargeCD7, @Charge通貨単位CD7, @Charge単位CD7, @Charge単価7
        , @ChargeCD8, @Charge通貨単位CD8, @Charge単位CD8, @Charge単価8
        , @ChargeCD9, @Charge通貨単位CD9, @Charge単位CD9, @Charge単価9
        , @ChargeCD10, @Charge通貨単位CD10, @Charge単位CD10, @Charge単価10
        , @ChargeCD11, @Charge通貨単位CD11, @Charge単位CD11, @Charge単価11
        , @ChargeCD12, @Charge通貨単位CD12, @Charge単位CD12, @Charge単価12
        , @ChargeCD13, @Charge通貨単位CD13, @Charge単位CD13, @Charge単価13
        , @ChargeCD14, @Charge通貨単位CD14, @Charge単位CD14, @Charge単価14
        , @ChargeCD15, @Charge通貨単位CD15, @Charge単位CD15, @Charge単価15
        , @ChargeCD16, @Charge通貨単位CD16, @Charge単位CD16, @Charge単価16
        , @ChargeCD17, @Charge通貨単位CD17, @Charge単位CD17, @Charge単価17
        , @ChargeCD18, @Charge通貨単位CD18, @Charge単位CD18, @Charge単価18
        , @ChargeCD19, @Charge通貨単位CD19, @Charge単位CD19, @Charge単価19
        , @ChargeCD20, @Charge通貨単位CD20, @Charge単位CD20, @Charge単価20
        , @TTS通貨CD, @TTS単価, @BaseFreight通貨CD, @BaseFreight単価
        , @GRI通貨CD, @GRI単価, @FreeTime, @FreeTime備考
        , @合計概算, @粗利, @粗利率, @サーチャージ改定日
        , @D_O_CHARGECD , @D_O_CHARGE通貨単位CD, @D_O_CHARGE単位CD, @D_O_CHARGE単価
        , @連携状態FLG
		-- 仕入情報
		, @仕入_請求先CD
        , @仕入_成約先状況1, @仕入_成約先状況2, @仕入_成約先状況3, @仕入_成約先状況4, @仕入_成約先状況5, @仕入_成約先状況6
        , @仕入_契約期間開始日, @仕入_契約期間終了日
        , @仕入_原価項目CD, @仕入_原価項目通貨CD, @仕入_原価項目単位CD, @仕入_原価項目単価
        , @仕入_備考, @仕入_発地CD, @仕入_船社CD, @仕入_ルートCD, @仕入_着地CD
        , @仕入_DOCFEECD, @仕入_DOCFEE通貨CD, @仕入_DOCFEE原価CD, @仕入_DOCFEE単価
        , @仕入_DOCFEE2CD, @仕入_DOCFEE2通貨CD, @仕入_DOCFEE2原価CD, @仕入_DOCFEE2単価
        , @仕入_THCCD, @仕入_THC通貨CD, @仕入_THC原価CD, @仕入_THC単価
        , @仕入_LSSCD, @仕入_LSS通貨CD, @仕入_LSS原価CD, @仕入_LSS単価
        , @仕入_FAFCD, @仕入_FAF通貨CD, @仕入_FAF原価CD, @仕入_FAF単価
        , @仕入_YASCD, @仕入_YAS通貨CD, @仕入_YAS原価CD, @仕入_YAS単価
        , @仕入_EBSCD, @仕入_EBS通貨CD, @仕入_EBS原価CD, @仕入_EBS単価
        , @仕入_CICCD, @仕入_CIC通貨CD, @仕入_CIC原価CD, @仕入_CIC単価
        , @仕入_EMCCD, @仕入_EMC通貨CD, @仕入_EMC原価CD, @仕入_EMC単価
        , @仕入_PCSCD, @仕入_PCS通貨CD, @仕入_PCS原価CD, @仕入_PCS単価
        , @仕入_OBSCD, @仕入_OBS通貨CD, @仕入_OBS原価CD, @仕入_OBS単価
        , @仕入_PSFCD, @仕入_PSF通貨CD, @仕入_PSF原価CD, @仕入_PSF単価
        , @仕入_PSSCD, @仕入_PSS通貨CD, @仕入_PSS原価CD, @仕入_PSS単価
        , @仕入_SEALFEECD, @仕入_SEALFEE通貨CD, @仕入_SEALFEE原価CD, @仕入_SEALFEE単価
        , @仕入_CMLCD, @仕入_CML通貨CD, @仕入_CML原価CD, @仕入_CML単価
        , @仕入_AMSCD, @仕入_AMS通貨CD, @仕入_AMS原価CD, @仕入_AMS単価
        , @仕入_EFFCD, @仕入_EFF通貨CD, @仕入_EFF原価CD, @仕入_EFF単価
        , @仕入_CAFCD, @仕入_CAF通貨CD, @仕入_CAF原価CD, @仕入_CAF単価
        , @仕入_CRCCD, @仕入_CRC通貨CD, @仕入_CRC原価CD, @仕入_CRC単価
        , @仕入_T_SCD, @仕入_T_S通貨CD, @仕入_T_S原価CD, @仕入_T_S単価
        , @仕入_ADDITIONALCD, @仕入_ADDITIONAL通貨CD, @仕入_ADDITIONAL原価CD, @仕入_ADDITIONAL単価
        , @仕入_HDSCD, @仕入_HDS通貨CD, @仕入_HDS原価CD, @仕入_HDS単価
        , @仕入_D_O交換費用2CD, @仕入_D_O交換費用2通貨CD, @仕入_D_O交換費用2原価CD, @仕入_D_O交換費用2単価
        , @仕入_EMC2CD, @仕入_EMC2通貨CD, @仕入_EMC2原価CD, @仕入_EMC2単価
        , @仕入_FAF_YAS_EBSCD, @仕入_FAF_YAS_EBS通貨CD, @仕入_FAF_YAS_EBS原価CD, @仕入_FAF_YAS_EBS単価
        , @仕入_SPCGCD, @仕入_SPCG通貨CD, @仕入_SPCG原価CD, @仕入_SPCG単価
        , @仕入_予備4CD, @仕入_予備4通貨CD, @仕入_予備4原価CD, @仕入_予備4単価
        , @仕入_予備5CD, @仕入_予備5通貨CD, @仕入_予備5原価CD, @仕入_予備5単価
        , @仕入_予備6CD, @仕入_予備6通貨CD, @仕入_予備6原価CD, @仕入_予備6単価
        , @仕入_予備7CD, @仕入_予備7通貨CD, @仕入_予備7原価CD, @仕入_予備7単価
        , @仕入_予備8CD, @仕入_予備8通貨CD, @仕入_予備8原価CD, @仕入_予備8単価
        , @仕入_予備9CD, @仕入_予備9通貨CD, @仕入_予備9原価CD, @仕入_予備9単価
        , @仕入_予備10CD, @仕入_予備10通貨CD, @仕入_予備10原価CD, @仕入_予備10単価
        , @仕入_予備11CD, @仕入_予備11通貨CD, @仕入_予備11原価CD, @仕入_予備11単価
        , @仕入_FreeTime, @仕入_FreeTime備考, @仕入_外貨合計, @仕入_円合計
		--売価更新処理を追加 2025/11/27 Totec-S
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
	    , @売価_D_OFEE2CD, @売価_D_OFEE2通貨CD, @売価_D_OFEE2原価CD, @売価_D_OFEE2単価
	    , @売価_CFSCHGCD, @売価_CFSCHG通貨CD, @売価_CFSCHG原価CD, @売価_CFSCHG単価
	    , @売価_DRSCD, @売価_DRS通貨CD, @売価_DRS原価CD, @売価_DRS単価
	    , @売価_HDCCD, @売価_HDC通貨CD, @売価_HDC原価CD, @売価_HDC単価
	    , @売価_搬出料CD, @売価_搬出料通貨CD, @売価_搬出料原価CD, @売価_搬出料単価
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
	    , @売価_TTS通貨CD, @売価_TTS単価
	    , @売価_BASEFREIGHT通貨CD, @売価_BASEFREIGHT単価
	    , @売価_GRI通貨CD, @売価_GRI単価;
		--売価更新処理を追加 2025/11/27 Totec-E
    WHILE @@FETCH_STATUS = 0
    BEGIN
      
	  -- 仕入の合計
	  SET @仕入_合計概算 = (@仕入_外貨合計 * ISNULL(@TTS単価,0)) + @仕入_円合計
	  
      -- 初期化
      SET @no = 0;
      DELETE FROM #TEMP_WK_MITUMORI_DETAIL_EDIT_SIIRE;
      DELETE FROM #TEMP_WK_MITUMORI_DETAIL_EDIT_BAIKA;
      DELETE FROM @surcharge_data;

	  --売価更新処理を追加 2025/11/27 Totec-S　※比較元変更（売価⇒仕入）
	  --選択行の前回分の売価情報を取得
      SELECT TOP (1) 
	         @売価_DOCFEE単価 = TB.DOCFEE単価
	       , @売価_DOCFEE2単価 = TB.[DOCFEE※単価]
	       , @売価_THC単価 = TB.THC単価
	       , @売価_LSS単価 = TB.LSS単価
	       , @売価_FAF単価 = TB.FAF単価
	       , @売価_YAS単価 = TB.YAS単価
	       , @売価_EBS単価 = TB.EBS単価
	       , @売価_CIC単価 = TB.CIC単価
	       , @売価_EMC単価 = TB.EMC単価
	       , @売価_PCS単価 = TB.PCS単価
	       , @売価_OBS単価 = TB.OBS単価
	       , @売価_PSF単価 = TB.PSF単価
	       , @売価_PSS単価 = TB.PSS単価
	       , @売価_SEALFEE単価 = TB.SEALFEE単価
	       , @売価_CML単価 = TB.CML単価
	       , @売価_AMS単価 = TB.AMS単価
	       , @売価_EFF単価 = TB.EFF単価
	       , @売価_CAF単価 = TB.CAF単価
	       , @売価_CRC単価 = TB.CRC単価
	       , @売価_T_S単価 = TB.T_S単価
	       , @売価_ADDITIONAL単価 = TB.ADDITIONAL単価
	       , @売価_HDS単価 = TB.HDS単価
	       , @売価_D_O交換費用2単価 = TB.[D_O交換費用※単価]
	       , @売価_D_OFEE2単価 = TB.[D_OFEE※単価]
	       , @売価_CFSCHG単価 = TB.CFSCHG単価
	       , @売価_DRS単価 = TB.DRS単価
	       , @売価_HDC単価 = TB.HDC単価
	       , @売価_搬出料単価 = TB.搬出料単価
	       , @売価_EMC2単価 = TB.[EMC※単価]
	       , @売価_FAF_YAS_EBS単価 = TB.FAF_YAS_EBS単価
	       , @売価_SPCG単価 = TB.SPCG単価
	       , @売価_予備4単価 = TB.予備4単価
	       , @売価_予備5単価 = TB.予備5単価
	       , @売価_予備6単価 = TB.予備6単価
	       , @売価_予備7単価 = TB.予備7単価
	       , @売価_予備8単価 = TB.予備8単価
	       , @売価_予備9単価 = TB.予備9単価
	       , @売価_予備10単価 = TB.予備10単価
	       , @売価_予備11単価 = TB.予備11単価
	       , @売価_BASEFREIGHT単価 = 0
	       , @売価_GRI単価 = TB.原価項目単価
		   , @売価_TTS単価 = 0
	    FROM T_仕入SB連携情報 TB
       WHERE TB.ルートCD       = @ルートCD
		 AND TB.船社CD         = @船社CD
		 AND TB.発地CD         = @発地CD
		 AND TB.着地CD         = @着地CD
	     AND TB.原価項目単位CD = @仕入_原価項目単位CD
		 AND TB.作業形態CD     = @作業形態CD
		 AND TB.請求先CD       = @仕入_請求先CD
		 AND TB.契約期間終了日 < @契約期間終了日
		 AND ((TB.請求先CD = 'FAK00001' AND (TB.成約先状況5 IS NULL OR TB.成約先状況5 = '')) OR TB.請求先CD <> 'FAK00001')
		 AND TB.Freight区分 = @Freight区分
		ORDER BY TB.契約期間終了日 DESC;
		--売価更新処理を追加 2025/11/27 Totec-E　※比較元変更（売価⇒仕入）

	  -- サーチャージ情報をユーザー定義型テーブルへ保持
	  INSERT INTO @surcharge_data VALUES
	  (
	      @仕入_DOCFEECD, @仕入_DOCFEE通貨CD, @仕入_DOCFEE原価CD, @仕入_DOCFEE単価
		, @仕入_DOCFEE2CD, @仕入_DOCFEE2通貨CD, @仕入_DOCFEE2原価CD, @仕入_DOCFEE2単価
        , @仕入_THCCD, @仕入_THC通貨CD, @仕入_THC原価CD, @仕入_THC単価
        , @仕入_LSSCD, @仕入_LSS通貨CD, @仕入_LSS原価CD, @仕入_LSS単価
        , @仕入_FAFCD, @仕入_FAF通貨CD, @仕入_FAF原価CD, @仕入_FAF単価
        , @仕入_YASCD, @仕入_YAS通貨CD, @仕入_YAS原価CD, @仕入_YAS単価
        , @仕入_EBSCD, @仕入_EBS通貨CD, @仕入_EBS原価CD, @仕入_EBS単価
        , @仕入_CICCD, @仕入_CIC通貨CD, @仕入_CIC原価CD, @仕入_CIC単価
        , @仕入_EMCCD, @仕入_EMC通貨CD, @仕入_EMC原価CD, @仕入_EMC単価
        , @仕入_PCSCD, @仕入_PCS通貨CD, @仕入_PCS原価CD, @仕入_PCS単価
        , @仕入_OBSCD, @仕入_OBS通貨CD, @仕入_OBS原価CD, @仕入_OBS単価
        , @仕入_PSFCD, @仕入_PSF通貨CD, @仕入_PSF原価CD, @仕入_PSF単価
        , @仕入_PSSCD, @仕入_PSS通貨CD, @仕入_PSS原価CD, @仕入_PSS単価
        , @仕入_SEALFEECD, @仕入_SEALFEE通貨CD, @仕入_SEALFEE原価CD, @仕入_SEALFEE単価
        , @仕入_CMLCD, @仕入_CML通貨CD, @仕入_CML原価CD, @仕入_CML単価
        , @仕入_AMSCD, @仕入_AMS通貨CD, @仕入_AMS原価CD, @仕入_AMS単価
        , @仕入_EFFCD, @仕入_EFF通貨CD, @仕入_EFF原価CD, @仕入_EFF単価
        , @仕入_CAFCD, @仕入_CAF通貨CD, @仕入_CAF原価CD, @仕入_CAF単価
        , @仕入_CRCCD, @仕入_CRC通貨CD, @仕入_CRC原価CD, @仕入_CRC単価
        , @仕入_T_SCD, @仕入_T_S通貨CD, @仕入_T_S原価CD, @仕入_T_S単価
        , @仕入_ADDITIONALCD, @仕入_ADDITIONAL通貨CD, @仕入_ADDITIONAL原価CD, @仕入_ADDITIONAL単価
        , @仕入_HDSCD, @仕入_HDS通貨CD, @仕入_HDS原価CD, @仕入_HDS単価
        , @仕入_D_O交換費用2CD, @仕入_D_O交換費用2通貨CD, @仕入_D_O交換費用2原価CD, @仕入_D_O交換費用2単価
        , @仕入_EMC2CD, @仕入_EMC2通貨CD, @仕入_EMC2原価CD, @仕入_EMC2単価
        , @仕入_FAF_YAS_EBSCD, @仕入_FAF_YAS_EBS通貨CD, @仕入_FAF_YAS_EBS原価CD, @仕入_FAF_YAS_EBS単価
        , @仕入_SPCGCD, @仕入_SPCG通貨CD, @仕入_SPCG原価CD, @仕入_SPCG単価
        , @仕入_予備4CD, @仕入_予備4通貨CD, @仕入_予備4原価CD, @仕入_予備4単価
        , @仕入_予備5CD, @仕入_予備5通貨CD, @仕入_予備5原価CD, @仕入_予備5単価
        , @仕入_予備6CD, @仕入_予備6通貨CD, @仕入_予備6原価CD, @仕入_予備6単価
        , @仕入_予備7CD, @仕入_予備7通貨CD, @仕入_予備7原価CD, @仕入_予備7単価
        , @仕入_予備8CD, @仕入_予備8通貨CD, @仕入_予備8原価CD, @仕入_予備8単価
        , @仕入_予備9CD, @仕入_予備9通貨CD, @仕入_予備9原価CD, @仕入_予備9単価
        , @仕入_予備10CD, @仕入_予備10通貨CD, @仕入_予備10原価CD, @仕入_予備10単価
        , @仕入_予備11CD, @仕入_予備11通貨CD, @仕入_予備11原価CD, @仕入_予備11単価
		--売価更新処理を追加 2025/11/27 Totec-S
		, @売価_DOCFEE単価
		, @売価_DOCFEE2単価
        , @売価_THC単価
        , @売価_LSS単価
        , @売価_FAF単価
        , @売価_YAS単価
        , @売価_EBS単価
        , @売価_CIC単価
        , @売価_EMC単価
        , @売価_PCS単価
        , @売価_OBS単価
        , @売価_PSF単価
        , @売価_PSS単価
        , @売価_SEALFEE単価
        , @売価_CML単価
        , @売価_AMS単価
        , @売価_EFF単価
        , @売価_CAF単価
        , @売価_CRC単価
        , @売価_T_S単価
        , @売価_ADDITIONAL単価
        , @売価_HDS単価
        , @売価_D_O交換費用2単価
		, @売価_D_OFEE2単価
        , @売価_CFSCHG単価
        , @売価_DRS単価
        , @売価_HDC単価
        , @売価_搬出料単価
        , @売価_EMC2単価
        , @売価_FAF_YAS_EBS単価
        , @売価_SPCG単価
        , @売価_予備4単価
        , @売価_予備5単価
        , @売価_予備6単価
        , @売価_予備7単価
        , @売価_予備8単価
        , @売価_予備9単価
        , @売価_予備10単価
        , @売価_予備11単価
		--売価更新処理を追加 2025/11/27 Totec-E
	  );

	  -- 一時テーブルに単価がNULLでない情報を追加していく
      IF @SURCHARGE01FLG = 1 
      BEGIN
        SET @no += 1;

		-- サーチャージ取得用のストアドを実行
        EXEC  dbo.GET_SURCHARGE_DATA_USE_IN_WK_MITUMORI 
		        @ChargeCD1, @surcharge_data, @out_surcharge_cd OUTPUT
			  , @out_surcharge_tuuka OUTPUT, @out_surcharge_tani OUTPUT
			  --売価更新処理を追加 2025/11/27 Totec
			  , @out_surcharge_tanka OUTPUT, @out_baika_tanka OUTPUT, @out_get_surcharge_return OUTPUT
			  , @out_get_surcharge_message OUTPUT
                
		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_EDIT_SIIRE
        VALUES
        --売価更新処理を追加 2025/11/27 Totec
        (@no, @out_surcharge_cd, @out_surcharge_tuuka, @out_surcharge_tani, @out_surcharge_tanka, NULL);

		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_EDIT_BAIKA
        VALUES
		--売価更新処理を追加 2025/11/27 Totec
        (@no, @ChargeCD1, @Charge通貨単位CD1, @Charge単位CD1, @Charge単価1, @out_baika_tanka);

      END;

	  IF @SURCHARGE02FLG = 1 
      BEGIN
        SET @no += 1;

		-- サーチャージ取得用のストアドを実行
        EXEC  dbo.GET_SURCHARGE_DATA_USE_IN_WK_MITUMORI 
		        @ChargeCD2, @surcharge_data, @out_surcharge_cd OUTPUT
			  , @out_surcharge_tuuka OUTPUT, @out_surcharge_tani OUTPUT
			  --売価更新処理を追加 2025/11/27 Totec
			  , @out_surcharge_tanka OUTPUT, @out_baika_tanka OUTPUT, @out_get_surcharge_return OUTPUT
			  , @out_get_surcharge_message OUTPUT
                
		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_EDIT_SIIRE
        VALUES
        --売価更新処理を追加 2025/11/27 Totec
        (@no, @out_surcharge_cd, @out_surcharge_tuuka, @out_surcharge_tani, @out_surcharge_tanka, NULL);

		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_EDIT_BAIKA
        VALUES
		--売価更新処理を追加 2025/11/27 Totec
        (@no, @ChargeCD2, @Charge通貨単位CD2, @Charge単位CD2, @Charge単価2, @out_baika_tanka);

      END;

	  IF @SURCHARGE03FLG = 1 
      BEGIN
        SET @no += 1;

		-- サーチャージ取得用のストアドを実行
        EXEC  dbo.GET_SURCHARGE_DATA_USE_IN_WK_MITUMORI 
		       @ChargeCD3, @surcharge_data, @out_surcharge_cd OUTPUT
			  , @out_surcharge_tuuka OUTPUT, @out_surcharge_tani OUTPUT
			  --売価更新処理を追加 2025/11/27 Totec
			  , @out_surcharge_tanka OUTPUT, @out_baika_tanka OUTPUT, @out_get_surcharge_return OUTPUT
			  , @out_get_surcharge_message OUTPUT
                
		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_EDIT_SIIRE
        VALUES
        --売価更新処理を追加 2025/11/27 Totec
        (@no, @out_surcharge_cd, @out_surcharge_tuuka, @out_surcharge_tani, @out_surcharge_tanka, NULL);

		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_EDIT_BAIKA
        VALUES
		--売価更新処理を追加 2025/11/27 Totec
        (@no, @ChargeCD3, @Charge通貨単位CD3, @Charge単位CD3, @Charge単価3, @out_baika_tanka);

      END;

	  IF @SURCHARGE04FLG = 1 
      BEGIN
        SET @no += 1;

		-- サーチャージ取得用のストアドを実行
        EXEC  dbo.GET_SURCHARGE_DATA_USE_IN_WK_MITUMORI 
		       @ChargeCD4, @surcharge_data, @out_surcharge_cd OUTPUT
			  , @out_surcharge_tuuka OUTPUT, @out_surcharge_tani OUTPUT
			  --売価更新処理を追加 2025/11/27 Totec
			  , @out_surcharge_tanka OUTPUT, @out_baika_tanka OUTPUT, @out_get_surcharge_return OUTPUT
			  , @out_get_surcharge_message OUTPUT
                
		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_EDIT_SIIRE
        VALUES
        --売価更新処理を追加 2025/11/27 Totec
        (@no, @out_surcharge_cd, @out_surcharge_tuuka, @out_surcharge_tani, @out_surcharge_tanka, NULL);

		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_EDIT_BAIKA
        VALUES
		--売価更新処理を追加 2025/11/27 Totec
        (@no, @ChargeCD4, @Charge通貨単位CD4, @Charge単位CD4, @Charge単価4, @out_baika_tanka);

      END;

	  IF @SURCHARGE05FLG = 1 
      BEGIN
        SET @no += 1;

		-- サーチャージ取得用のストアドを実行
        EXEC  dbo.GET_SURCHARGE_DATA_USE_IN_WK_MITUMORI 
		        @ChargeCD5, @surcharge_data, @out_surcharge_cd OUTPUT
			  , @out_surcharge_tuuka OUTPUT, @out_surcharge_tani OUTPUT
			  --売価更新処理を追加 2025/11/27 Totec
			  , @out_surcharge_tanka OUTPUT, @out_baika_tanka OUTPUT, @out_get_surcharge_return OUTPUT
			  , @out_get_surcharge_message OUTPUT
                
		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_EDIT_SIIRE
        VALUES
        --売価更新処理を追加 2025/11/27 Totec
        (@no, @out_surcharge_cd, @out_surcharge_tuuka, @out_surcharge_tani, @out_surcharge_tanka, NULL);

		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_EDIT_BAIKA
        VALUES
		--売価更新処理を追加 2025/11/27 Totec
        (@no, @ChargeCD5, @Charge通貨単位CD5, @Charge単位CD5, @Charge単価5, @out_baika_tanka);

      END;
	  
	  IF @SURCHARGE06FLG = 1 
      BEGIN
        SET @no += 1;

		-- サーチャージ取得用のストアドを実行
        EXEC  dbo.GET_SURCHARGE_DATA_USE_IN_WK_MITUMORI 
		        @ChargeCD6, @surcharge_data, @out_surcharge_cd OUTPUT
			  , @out_surcharge_tuuka OUTPUT, @out_surcharge_tani OUTPUT
			  --売価更新処理を追加 2025/11/27 Totec
			  , @out_surcharge_tanka OUTPUT, @out_baika_tanka OUTPUT, @out_get_surcharge_return OUTPUT
			  , @out_get_surcharge_message OUTPUT
                
		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_EDIT_SIIRE
        VALUES
        --売価更新処理を追加 2025/11/27 Totec
        (@no, @out_surcharge_cd, @out_surcharge_tuuka, @out_surcharge_tani, @out_surcharge_tanka, NULL);

		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_EDIT_BAIKA
        VALUES
		--売価更新処理を追加 2025/11/27 Totec
        (@no, @ChargeCD6, @Charge通貨単位CD6, @Charge単位CD6, @Charge単価6, @out_baika_tanka);

      END;
	  
	  IF @SURCHARGE07FLG = 1 
      BEGIN
        SET @no += 1;

		-- サーチャージ取得用のストアドを実行
        EXEC  dbo.GET_SURCHARGE_DATA_USE_IN_WK_MITUMORI 
		        @ChargeCD7, @surcharge_data, @out_surcharge_cd OUTPUT
			  , @out_surcharge_tuuka OUTPUT, @out_surcharge_tani OUTPUT
			  --売価更新処理を追加 2025/11/27 Totec
			  , @out_surcharge_tanka OUTPUT, @out_baika_tanka OUTPUT, @out_get_surcharge_return OUTPUT
			  , @out_get_surcharge_message OUTPUT
                
		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_EDIT_SIIRE
        VALUES
        --売価更新処理を追加 2025/11/27 Totec
        (@no, @out_surcharge_cd, @out_surcharge_tuuka, @out_surcharge_tani, @out_surcharge_tanka, NULL);

		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_EDIT_BAIKA
        VALUES
		--売価更新処理を追加 2025/11/27 Totec
        (@no, @ChargeCD7, @Charge通貨単位CD7, @Charge単位CD7, @Charge単価7, @out_baika_tanka);

      END;

	  IF @SURCHARGE08FLG = 1 
      BEGIN
        SET @no += 1;

		-- サーチャージ取得用のストアドを実行
        EXEC  dbo.GET_SURCHARGE_DATA_USE_IN_WK_MITUMORI 
		        @ChargeCD8, @surcharge_data, @out_surcharge_cd OUTPUT
			  , @out_surcharge_tuuka OUTPUT, @out_surcharge_tani OUTPUT
			  --売価更新処理を追加 2025/11/27 Totec
			  , @out_surcharge_tanka OUTPUT, @out_baika_tanka OUTPUT, @out_get_surcharge_return OUTPUT
			  , @out_get_surcharge_message OUTPUT
                
		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_EDIT_SIIRE
        VALUES
        --売価更新処理を追加 2025/11/27 Totec
        (@no, @out_surcharge_cd, @out_surcharge_tuuka, @out_surcharge_tani, @out_surcharge_tanka, NULL);

		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_EDIT_BAIKA
        VALUES
		--売価更新処理を追加 2025/11/27 Totec
        (@no, @ChargeCD8, @Charge通貨単位CD8, @Charge単位CD8, @Charge単価8, @out_baika_tanka);

      END;

	  IF @SURCHARGE09FLG = 1 
      BEGIN
        SET @no += 1;

		-- サーチャージ取得用のストアドを実行
        EXEC  dbo.GET_SURCHARGE_DATA_USE_IN_WK_MITUMORI 
		        @ChargeCD9, @surcharge_data, @out_surcharge_cd OUTPUT
			  , @out_surcharge_tuuka OUTPUT, @out_surcharge_tani OUTPUT
			  --売価更新処理を追加 2025/11/27 Totec
			  , @out_surcharge_tanka OUTPUT, @out_baika_tanka OUTPUT, @out_get_surcharge_return OUTPUT
			  , @out_get_surcharge_message OUTPUT
                
		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_EDIT_SIIRE
        VALUES
        --売価更新処理を追加 2025/11/27 Totec
        (@no, @out_surcharge_cd, @out_surcharge_tuuka, @out_surcharge_tani, @out_surcharge_tanka, NULL);

		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_EDIT_BAIKA
        VALUES
		--売価更新処理を追加 2025/11/27 Totec
        (@no, @ChargeCD9, @Charge通貨単位CD9, @Charge単位CD9, @Charge単価9, @out_baika_tanka);

      END;

	  IF @SURCHARGE10FLG = 1 
      BEGIN
        SET @no += 1;

		-- サーチャージ取得用のストアドを実行
        EXEC  dbo.GET_SURCHARGE_DATA_USE_IN_WK_MITUMORI 
		        @ChargeCD10, @surcharge_data, @out_surcharge_cd OUTPUT
			  , @out_surcharge_tuuka OUTPUT, @out_surcharge_tani OUTPUT
			  --売価更新処理を追加 2025/11/27 Totec
			  , @out_surcharge_tanka OUTPUT, @out_baika_tanka OUTPUT, @out_get_surcharge_return OUTPUT
			  , @out_get_surcharge_message OUTPUT
                
		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_EDIT_SIIRE
        VALUES
        --売価更新処理を追加 2025/11/27 Totec
        (@no, @out_surcharge_cd, @out_surcharge_tuuka, @out_surcharge_tani, @out_surcharge_tanka, NULL);

		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_EDIT_BAIKA
        VALUES
		--売価更新処理を追加 2025/11/27 Totec
        (@no, @ChargeCD10, @Charge通貨単位CD10, @Charge単位CD10, @Charge単価10, @out_baika_tanka);

      END;

	  IF @SURCHARGE11FLG = 1 
      BEGIN
        SET @no += 1;

		-- サーチャージ取得用のストアドを実行
        EXEC  dbo.GET_SURCHARGE_DATA_USE_IN_WK_MITUMORI 
		        @ChargeCD11, @surcharge_data, @out_surcharge_cd OUTPUT
			  , @out_surcharge_tuuka OUTPUT, @out_surcharge_tani OUTPUT
			  --売価更新処理を追加 2025/11/27 Totec
			  , @out_surcharge_tanka OUTPUT, @out_baika_tanka OUTPUT, @out_get_surcharge_return OUTPUT
			  , @out_get_surcharge_message OUTPUT
                
		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_EDIT_SIIRE
        VALUES
        --売価更新処理を追加 2025/11/27 Totec
        (@no, @out_surcharge_cd, @out_surcharge_tuuka, @out_surcharge_tani, @out_surcharge_tanka, NULL);

		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_EDIT_BAIKA
        VALUES
		--売価更新処理を追加 2025/11/27 Totec
        (@no, @ChargeCD11, @Charge通貨単位CD11, @Charge単位CD11, @Charge単価11, @out_baika_tanka);

      END;

	  IF @SURCHARGE12FLG = 1 
      BEGIN
        SET @no += 1;

		-- サーチャージ取得用のストアドを実行
        EXEC  dbo.GET_SURCHARGE_DATA_USE_IN_WK_MITUMORI 
		        @ChargeCD12, @surcharge_data, @out_surcharge_cd OUTPUT
			  , @out_surcharge_tuuka OUTPUT, @out_surcharge_tani OUTPUT
			  --売価更新処理を追加 2025/11/27 Totec
			  , @out_surcharge_tanka OUTPUT, @out_baika_tanka OUTPUT, @out_get_surcharge_return OUTPUT
			  , @out_get_surcharge_message OUTPUT
                
		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_EDIT_SIIRE
        VALUES
        --売価更新処理を追加 2025/11/27 Totec
        (@no, @out_surcharge_cd, @out_surcharge_tuuka, @out_surcharge_tani, @out_surcharge_tanka, NULL);

		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_EDIT_BAIKA
        VALUES
		--売価更新処理を追加 2025/11/27 Totec
        (@no, @ChargeCD12, @Charge通貨単位CD12, @Charge単位CD12, @Charge単価12, @out_baika_tanka);

      END;

	  IF @SURCHARGE13FLG = 1 
      BEGIN
        SET @no += 1;

		-- サーチャージ取得用のストアドを実行
        EXEC  dbo.GET_SURCHARGE_DATA_USE_IN_WK_MITUMORI 
		        @ChargeCD13, @surcharge_data, @out_surcharge_cd OUTPUT
			  , @out_surcharge_tuuka OUTPUT, @out_surcharge_tani OUTPUT
			  --売価更新処理を追加 2025/11/27 Totec
			  , @out_surcharge_tanka OUTPUT, @out_baika_tanka OUTPUT, @out_get_surcharge_return OUTPUT
			  , @out_get_surcharge_message OUTPUT
                
		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_EDIT_SIIRE
        VALUES
        --売価更新処理を追加 2025/11/27 Totec
        (@no, @out_surcharge_cd, @out_surcharge_tuuka, @out_surcharge_tani, @out_surcharge_tanka, NULL);

		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_EDIT_BAIKA
        VALUES
		--売価更新処理を追加 2025/11/27 Totec
        (@no, @ChargeCD13, @Charge通貨単位CD13, @Charge単位CD13, @Charge単価13, @out_baika_tanka);

      END;

	  IF @SURCHARGE14FLG = 1 
      BEGIN
        SET @no += 1;

		-- サーチャージ取得用のストアドを実行
        EXEC  dbo.GET_SURCHARGE_DATA_USE_IN_WK_MITUMORI 
		        @ChargeCD14, @surcharge_data, @out_surcharge_cd OUTPUT
			  , @out_surcharge_tuuka OUTPUT, @out_surcharge_tani OUTPUT
			  --売価更新処理を追加 2025/11/27 Totec
			  , @out_surcharge_tanka OUTPUT, @out_baika_tanka OUTPUT, @out_get_surcharge_return OUTPUT
			  , @out_get_surcharge_message OUTPUT
                
		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_EDIT_SIIRE
        VALUES
        --売価更新処理を追加 2025/11/27 Totec
        (@no, @out_surcharge_cd, @out_surcharge_tuuka, @out_surcharge_tani, @out_surcharge_tanka, NULL);

		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_EDIT_BAIKA
        VALUES
		--売価更新処理を追加 2025/11/27 Totec
        (@no, @ChargeCD14, @Charge通貨単位CD14, @Charge単位CD14, @Charge単価14, @out_baika_tanka);

      END;

	  IF @SURCHARGE15FLG = 1 
      BEGIN
        SET @no += 1;

		-- サーチャージ取得用のストアドを実行
        EXEC  dbo.GET_SURCHARGE_DATA_USE_IN_WK_MITUMORI 
		        @ChargeCD15, @surcharge_data, @out_surcharge_cd OUTPUT
			  , @out_surcharge_tuuka OUTPUT, @out_surcharge_tani OUTPUT
			  --売価更新処理を追加 2025/11/27 Totec
			  , @out_surcharge_tanka OUTPUT, @out_baika_tanka OUTPUT, @out_get_surcharge_return OUTPUT
			  , @out_get_surcharge_message OUTPUT
                
		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_EDIT_SIIRE
        VALUES
        --売価更新処理を追加 2025/11/27 Totec
        (@no, @out_surcharge_cd, @out_surcharge_tuuka, @out_surcharge_tani, @out_surcharge_tanka, NULL);

		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_EDIT_BAIKA
        VALUES
		--売価更新処理を追加 2025/11/27 Totec
        (@no, @ChargeCD15, @Charge通貨単位CD15, @Charge単位CD15, @Charge単価15, @out_baika_tanka);

      END;

	  IF @SURCHARGE16FLG = 1 
      BEGIN
        SET @no += 1;

		-- サーチャージ取得用のストアドを実行
        EXEC  dbo.GET_SURCHARGE_DATA_USE_IN_WK_MITUMORI 
		        @ChargeCD16, @surcharge_data, @out_surcharge_cd OUTPUT
			  , @out_surcharge_tuuka OUTPUT, @out_surcharge_tani OUTPUT
			  --売価更新処理を追加 2025/11/27 Totec
			  , @out_surcharge_tanka OUTPUT, @out_baika_tanka OUTPUT, @out_get_surcharge_return OUTPUT
			  , @out_get_surcharge_message OUTPUT
                
		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_EDIT_SIIRE
        VALUES
        --売価更新処理を追加 2025/11/27 Totec
        (@no, @out_surcharge_cd, @out_surcharge_tuuka, @out_surcharge_tani, @out_surcharge_tanka, NULL);

		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_EDIT_BAIKA
        VALUES
		--売価更新処理を追加 2025/11/27 Totec
        (@no, @ChargeCD16, @Charge通貨単位CD16, @Charge単位CD16, @Charge単価16, @out_baika_tanka);

      END;

	  IF @SURCHARGE17FLG = 1 
      BEGIN
        SET @no += 1;

		-- サーチャージ取得用のストアドを実行
        EXEC  dbo.GET_SURCHARGE_DATA_USE_IN_WK_MITUMORI 
		        @ChargeCD17, @surcharge_data, @out_surcharge_cd OUTPUT
			  , @out_surcharge_tuuka OUTPUT, @out_surcharge_tani OUTPUT
			  --売価更新処理を追加 2025/11/27 Totec
			  , @out_surcharge_tanka OUTPUT, @out_baika_tanka OUTPUT, @out_get_surcharge_return OUTPUT
			  , @out_get_surcharge_message OUTPUT
                
		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_EDIT_SIIRE
        VALUES
        --売価更新処理を追加 2025/11/27 Totec
        (@no, @out_surcharge_cd, @out_surcharge_tuuka, @out_surcharge_tani, @out_surcharge_tanka, NULL);

		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_EDIT_BAIKA
        VALUES
		--売価更新処理を追加 2025/11/27 Totec
        (@no, @ChargeCD17, @Charge通貨単位CD17, @Charge単位CD17, @Charge単価17, @out_baika_tanka);

      END;

	  IF @SURCHARGE18FLG = 1 
      BEGIN
        SET @no += 1;

		-- サーチャージ取得用のストアドを実行
        EXEC  dbo.GET_SURCHARGE_DATA_USE_IN_WK_MITUMORI 
		        @ChargeCD18, @surcharge_data, @out_surcharge_cd OUTPUT
			  , @out_surcharge_tuuka OUTPUT, @out_surcharge_tani OUTPUT
			  --売価更新処理を追加 2025/11/27 Totec
			  , @out_surcharge_tanka OUTPUT, @out_baika_tanka OUTPUT, @out_get_surcharge_return OUTPUT
			  , @out_get_surcharge_message OUTPUT
                
		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_EDIT_SIIRE
        VALUES
        --売価更新処理を追加 2025/11/27 Totec
        (@no, @out_surcharge_cd, @out_surcharge_tuuka, @out_surcharge_tani, @out_surcharge_tanka,NULL);

		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_EDIT_BAIKA
        VALUES
		--売価更新処理を追加 2025/11/27 Totec
        (@no, @ChargeCD18, @Charge通貨単位CD18, @Charge単位CD18, @Charge単価18, @out_baika_tanka);

      END;

	  IF @SURCHARGE19FLG = 1 
      BEGIN
        SET @no += 1;

		-- サーチャージ取得用のストアドを実行
        EXEC  dbo.GET_SURCHARGE_DATA_USE_IN_WK_MITUMORI 
		        @ChargeCD19, @surcharge_data, @out_surcharge_cd OUTPUT
			  , @out_surcharge_tuuka OUTPUT, @out_surcharge_tani OUTPUT
			  --売価更新処理を追加 2025/11/27 Totec
			  , @out_surcharge_tanka OUTPUT, @out_baika_tanka OUTPUT, @out_get_surcharge_return OUTPUT
			  , @out_get_surcharge_message OUTPUT
                
		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_EDIT_SIIRE
        VALUES
        --売価更新処理を追加 2025/11/27 Totec
        (@no, @out_surcharge_cd, @out_surcharge_tuuka, @out_surcharge_tani, @out_surcharge_tanka, NULL);

		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_EDIT_BAIKA
        VALUES
		--売価更新処理を追加 2025/11/27 Totec
        (@no, @ChargeCD19, @Charge通貨単位CD19, @Charge単位CD19, @Charge単価19, @out_baika_tanka);

      END;

	  IF @SURCHARGE20FLG = 1 
      BEGIN
        SET @no += 1;

		-- サーチャージ取得用のストアドを実行
        EXEC  dbo.GET_SURCHARGE_DATA_USE_IN_WK_MITUMORI 
		        @ChargeCD20, @surcharge_data, @out_surcharge_cd OUTPUT
			  , @out_surcharge_tuuka OUTPUT, @out_surcharge_tani OUTPUT
			  --売価更新処理を追加 2025/11/27 Totec
			  , @out_surcharge_tanka OUTPUT, @out_baika_tanka OUTPUT, @out_get_surcharge_return OUTPUT
			  , @out_get_surcharge_message OUTPUT
                
		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_EDIT_SIIRE
        VALUES
        --売価更新処理を追加 2025/11/27 Totec
        (@no, @out_surcharge_cd, @out_surcharge_tuuka, @out_surcharge_tani, @out_surcharge_tanka, NULL);

		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_EDIT_BAIKA
        VALUES
		--売価更新処理を追加 2025/11/27 Totec
        (@no, @ChargeCD20, @Charge通貨単位CD20, @Charge単位CD20, @Charge単価20, @out_baika_tanka);

      END;

	  WHILE @no < 20
      BEGIN
        SET @no += 1;
        INSERT INTO #TEMP_WK_MITUMORI_DETAIL_EDIT_SIIRE
        VALUES
		--売価更新処理を追加 2025/11/27 Totec
        (@no, NULL, NULL, NULL, NULL, NULL);

		INSERT INTO #TEMP_WK_MITUMORI_DETAIL_EDIT_BAIKA
        VALUES
		--売価更新処理を追加 2025/11/27 Totec
        (@no, NULL, NULL, NULL, NULL, NULL);
      END;

--set @errmsg = '5'
--EXECUTE [loopback].[TESTSYSTEM].[dbo].[P_INS_T_SYSTEM_LOG] 1 , @errmsg  ,'' ,''

      -- 仕入の登録処理
      INSERT INTO WK_見積明細情報
      SELECT
          @out_run_no ,@in_tanto,'仕入', @管理NO, @in_tanto, NULL , @成約NO, @成約NO枝番, @成約NO行
        , @貨物区分, @契約顧客区分, @仕入_請求先CD
        , @仕入_成約先状況1, @仕入_成約先状況2, @仕入_成約先状況3, @仕入_成約先状況4, @仕入_成約先状況5, @仕入_成約先状況6
        , @作業形態CD, @荷主CD, @仕入_契約期間開始日, @仕入_契約期間終了日
        , @仕入_発地CD, @仕入_船社CD, @仕入_ルートCD, @仕入_着地CD
/* PPCC表示 20241114 H.Kuriyama-S */
        , @Freight区分
/* PPCC表示 20241114 H.Kuriyama-E */
        , @仕入_原価項目CD, @仕入_原価項目通貨CD, @仕入_原価項目単位CD, @仕入_原価項目単価
        , @仕入_備考, NULL, NULL, NULL, NULL,  NULL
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
        , NULL, NULL, @仕入_原価項目通貨CD, @仕入_原価項目単価, @仕入_原価項目通貨CD, @仕入_原価項目単価 + ISNULL(@BASEFREIGHT単価,0)
		, @仕入_FreeTime, @仕入_FreeTime備考, @仕入_合計概算, @粗利, @粗利率, NULL
	    , NULL,NULL,NULL,NULL,@連携状態FLG
		--並び順用項目
		, @仕入_契約期間開始日, @仕入_契約期間終了日, @仕入_発地CD, @仕入_船社CD, @仕入_ルートCD, @仕入_着地CD, @仕入_FreeTime, @仕入_原価項目単位CD
       -- 2023/10/03 項目追加対応 Nomoto-S
        ,'1'          -- FAK_FLG
        ,@仕入_請求先CD
		,GETDATE() -- CrtDatetime
        ,'WK_MITUMORI_DETAIL_EDIT'          -- CrtPgmID
        ,NULL          -- CrtUserID
        ,NULL          -- UpdDatetime
        ,NULL          -- UpdPgmID
        ,NULL          -- UpdUserID
       -- 2023/10/03 項目追加対応 Nomoto-E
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
        ,NULL          -- 売価_CHARGE単価20
        ,NULL          -- 売価_GRI単価
        ,NULL          -- 売価_BASEFREIGHT単価
		--売価更新処理を追加 2025/11/27 Totec-E
      FROM
        #TEMP_WK_MITUMORI_DETAIL_EDIT_SIIRE;

--set @errmsg = '6'
--EXECUTE [loopback].[TESTSYSTEM].[dbo].[P_INS_T_SYSTEM_LOG] 1 , @errmsg  ,'' ,''


	  -- 売価の登録処理
      INSERT INTO WK_見積明細情報
      SELECT 
          @out_run_no, @in_tanto, '売価タリフ', @管理NO, @in_tanto, @処理区分, @成約NO, @成約NO枝番, @成約NO行
        , @貨物区分, @契約顧客区分, @請求先CD
        , @成約先状況1, @成約先状況2, @成約先状況3, @成約先状況4, @成約先状況5, @成約先状況6
        , @作業形態CD, @荷主CD, @契約期間開始日, @契約期間終了日
        , @発地CD, @船社CD, @ルートCD, @着地CD
/* PPCC表示 20241114 H.Kuriyama-S */
        , @Freight区分
/* PPCC表示 20241114 H.Kuriyama-E */
        , @請求項目CD, @請求項目通貨CD, @請求項目単位CD, @請求項目単価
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
        , @TTS通貨CD, @TTS単価, @BASEFREIGHT通貨CD, @BASEFREIGHT単価, @GRI通貨CD, @GRI単価
		, @FreeTime, @FreeTime備考, @合計概算, @粗利, @粗利率 ,@サーチャージ改定日 
	    , @D_O_CHARGECD, @D_O_CHARGE通貨単位CD, @D_O_CHARGE単位CD, @D_O_CHARGE単価, @連携状態FLG
		--並び順用項目
		, @仕入_契約期間開始日, @仕入_契約期間終了日, @仕入_発地CD, @仕入_船社CD, @仕入_ルートCD, @仕入_着地CD
		, @仕入_FreeTime, @仕入_原価項目単位CD
       -- 2023/10/03 項目追加対応 Nomoto-S
        ,'1'          -- FAK_FLG
        ,@仕入_請求先CD
		,GETDATE() -- CrtDatetime
        ,'WK_MITUMORI_DETAIL_EDIT'          -- CrtPgmID
        ,NULL          -- CrtUserID
        ,NULL          -- UpdDatetime
        ,NULL          -- UpdPgmID
        ,NULL          -- UpdUserID
        -- 2023/10/03 項目追加対応 Nomoto-E
	    --売価更新処理を追加 2025/11/27 Totec-S
	    ,MAX(CASE WHEN No = 1 THEN BaikaTanka END) -- 売価_CHARGE単価01
	    ,MAX(CASE WHEN No = 2 THEN BaikaTanka END) -- 売価_CHARGE単価02
	    ,MAX(CASE WHEN No = 3 THEN BaikaTanka END) -- 売価_CHARGE単価03
	    ,MAX(CASE WHEN No = 4 THEN BaikaTanka END) -- 売価_CHARGE単価04
	    ,MAX(CASE WHEN No = 5 THEN BaikaTanka END) -- 売価_CHARGE単価05
	    ,MAX(CASE WHEN No = 6 THEN BaikaTanka END) -- 売価_CHARGE単価06
	    ,MAX(CASE WHEN No = 7 THEN BaikaTanka END) -- 売価_CHARGE単価07
	    ,MAX(CASE WHEN No = 8 THEN BaikaTanka END) -- 売価_CHARGE単価08
	    ,MAX(CASE WHEN No = 9 THEN BaikaTanka END) -- 売価_CHARGE単価09
	    ,MAX(CASE WHEN No = 10 THEN BaikaTanka END) -- 売価_CHARGE単価10
	    ,MAX(CASE WHEN No = 11 THEN BaikaTanka END) -- 売価_CHARGE単価11
	    ,MAX(CASE WHEN No = 12 THEN BaikaTanka END) -- 売価_CHARGE単価12
	    ,MAX(CASE WHEN No = 13 THEN BaikaTanka END) -- 売価_CHARGE単価13
	    ,MAX(CASE WHEN No = 14 THEN BaikaTanka END) -- 売価_CHARGE単価14
	    ,MAX(CASE WHEN No = 15 THEN BaikaTanka END) -- 売価_CHARGE単価15
	    ,MAX(CASE WHEN No = 16 THEN BaikaTanka END) -- 売価_CHARGE単価16
	    ,MAX(CASE WHEN No = 17 THEN BaikaTanka END) -- 売価_CHARGE単価17
	    ,MAX(CASE WHEN No = 18 THEN BaikaTanka END) -- 売価_CHARGE単価18
	    ,MAX(CASE WHEN No = 19 THEN BaikaTanka END) -- 売価_CHARGE単価19
	    ,MAX(CASE WHEN No = 20 THEN BaikaTanka END) -- 売価_CHARGE単価20
        ,@売価_GRI単価          -- 売価_GRI単価
        ,@売価_BASEFREIGHT単価  -- 売価_BASEFREIGHT単価
	    --売価更新処理を追加 2025/11/27 Totec-E
      FROM
        #TEMP_WK_MITUMORI_DETAIL_EDIT_BAIKA;

--set @errmsg = '7'
--EXECUTE [loopback].[TESTSYSTEM].[dbo].[P_INS_T_SYSTEM_LOG] 1 , @errmsg  ,'' ,''
       
      -- 次レコード読み込み
      FETCH NEXT FROM cur
        INTO
          @管理No, @処理区分
        , @成約NO, @成約NO枝番, @成約NO行
        , @貨物区分, @契約顧客区分, @請求先CD
        , @成約先状況1, @成約先状況2, @成約先状況3
        , @成約先状況4, @成約先状況5, @成約先状況6
        , @作業形態CD, @荷主CD, @契約期間開始日, @契約期間終了日
		, @発地CD, @船社CD, @ルートCD, @着地CD
/* PPCC表示 20241114 H.Kuriyama-S */
        , @Freight区分
/* PPCC表示 20241114 H.Kuriyama-E */
        , @請求項目CD, @請求項目通貨CD, @請求項目単位CD, @請求項目単価
        , @備考, @運送形態CD
        , @発地2CD, @発地2住所, @着地2CD, @着地2住所
        , @ChargeCD1, @Charge通貨単位CD1, @Charge単位CD1, @Charge単価1
        , @ChargeCD2, @Charge通貨単位CD2, @Charge単位CD2, @Charge単価2
        , @ChargeCD3, @Charge通貨単位CD3, @Charge単位CD3, @Charge単価3
        , @ChargeCD4, @Charge通貨単位CD4, @Charge単位CD4, @Charge単価4
        , @ChargeCD5, @Charge通貨単位CD5, @Charge単位CD5, @Charge単価5
        , @ChargeCD6, @Charge通貨単位CD6, @Charge単位CD6, @Charge単価6
        , @ChargeCD7, @Charge通貨単位CD7, @Charge単位CD7, @Charge単価7
        , @ChargeCD8, @Charge通貨単位CD8, @Charge単位CD8, @Charge単価8
        , @ChargeCD9, @Charge通貨単位CD9, @Charge単位CD9, @Charge単価9
        , @ChargeCD10, @Charge通貨単位CD10, @Charge単位CD10, @Charge単価10
        , @ChargeCD11, @Charge通貨単位CD11, @Charge単位CD11, @Charge単価11
        , @ChargeCD12, @Charge通貨単位CD12, @Charge単位CD12, @Charge単価12
        , @ChargeCD13, @Charge通貨単位CD13, @Charge単位CD13, @Charge単価13
        , @ChargeCD14, @Charge通貨単位CD14, @Charge単位CD14, @Charge単価14
        , @ChargeCD15, @Charge通貨単位CD15, @Charge単位CD15, @Charge単価15
        , @ChargeCD16, @Charge通貨単位CD16, @Charge単位CD16, @Charge単価16
        , @ChargeCD17, @Charge通貨単位CD17, @Charge単位CD17, @Charge単価17
        , @ChargeCD18, @Charge通貨単位CD18, @Charge単位CD18, @Charge単価18
        , @ChargeCD19, @Charge通貨単位CD19, @Charge単位CD19, @Charge単価19
        , @ChargeCD20, @Charge通貨単位CD20, @Charge単位CD20, @Charge単価20
        , @TTS通貨CD, @TTS単価, @BaseFreight通貨CD, @BaseFreight単価
        , @GRI通貨CD, @GRI単価, @FreeTime, @FreeTime備考
        , @合計概算, @粗利, @粗利率, @サーチャージ改定日
        , @D_O_CHARGECD , @D_O_CHARGE通貨単位CD, @D_O_CHARGE単位CD, @D_O_CHARGE単価
        , @連携状態FLG
		-- 売価情報
		, @仕入_請求先CD
        , @仕入_成約先状況1, @仕入_成約先状況2, @仕入_成約先状況3, @仕入_成約先状況4, @仕入_成約先状況5, @仕入_成約先状況6
        , @仕入_契約期間開始日, @仕入_契約期間終了日
        , @仕入_原価項目CD, @仕入_原価項目通貨CD, @仕入_原価項目単位CD, @仕入_原価項目単価
        , @仕入_備考, @仕入_発地CD, @仕入_船社CD, @仕入_ルートCD, @仕入_着地CD
        , @仕入_DOCFEECD, @仕入_DOCFEE通貨CD, @仕入_DOCFEE原価CD, @仕入_DOCFEE単価
        , @仕入_DOCFEE2CD, @仕入_DOCFEE2通貨CD, @仕入_DOCFEE2原価CD, @仕入_DOCFEE2単価
        , @仕入_THCCD, @仕入_THC通貨CD, @仕入_THC原価CD, @仕入_THC単価
        , @仕入_LSSCD, @仕入_LSS通貨CD, @仕入_LSS原価CD, @仕入_LSS単価
        , @仕入_FAFCD, @仕入_FAF通貨CD, @仕入_FAF原価CD, @仕入_FAF単価
        , @仕入_YASCD, @仕入_YAS通貨CD, @仕入_YAS原価CD, @仕入_YAS単価
        , @仕入_EBSCD, @仕入_EBS通貨CD, @仕入_EBS原価CD, @仕入_EBS単価
        , @仕入_CICCD, @仕入_CIC通貨CD, @仕入_CIC原価CD, @仕入_CIC単価
        , @仕入_EMCCD, @仕入_EMC通貨CD, @仕入_EMC原価CD, @仕入_EMC単価
        , @仕入_PCSCD, @仕入_PCS通貨CD, @仕入_PCS原価CD, @仕入_PCS単価
        , @仕入_OBSCD, @仕入_OBS通貨CD, @仕入_OBS原価CD, @仕入_OBS単価
        , @仕入_PSFCD, @仕入_PSF通貨CD, @仕入_PSF原価CD, @仕入_PSF単価
        , @仕入_PSSCD, @仕入_PSS通貨CD, @仕入_PSS原価CD, @仕入_PSS単価
        , @仕入_SEALFEECD, @仕入_SEALFEE通貨CD, @仕入_SEALFEE原価CD, @仕入_SEALFEE単価
        , @仕入_CMLCD, @仕入_CML通貨CD, @仕入_CML原価CD, @仕入_CML単価
        , @仕入_AMSCD, @仕入_AMS通貨CD, @仕入_AMS原価CD, @仕入_AMS単価
        , @仕入_EFFCD, @仕入_EFF通貨CD, @仕入_EFF原価CD, @仕入_EFF単価
        , @仕入_CAFCD, @仕入_CAF通貨CD, @仕入_CAF原価CD, @仕入_CAF単価
        , @仕入_CRCCD, @仕入_CRC通貨CD, @仕入_CRC原価CD, @仕入_CRC単価
        , @仕入_T_SCD, @仕入_T_S通貨CD, @仕入_T_S原価CD, @仕入_T_S単価
        , @仕入_ADDITIONALCD, @仕入_ADDITIONAL通貨CD, @仕入_ADDITIONAL原価CD, @仕入_ADDITIONAL単価
        , @仕入_HDSCD, @仕入_HDS通貨CD, @仕入_HDS原価CD, @仕入_HDS単価
        , @仕入_D_O交換費用2CD, @仕入_D_O交換費用2通貨CD, @仕入_D_O交換費用2原価CD, @仕入_D_O交換費用2単価
        , @仕入_EMC2CD, @仕入_EMC2通貨CD, @仕入_EMC2原価CD, @仕入_EMC2単価
        , @仕入_FAF_YAS_EBSCD, @仕入_FAF_YAS_EBS通貨CD, @仕入_FAF_YAS_EBS原価CD, @仕入_FAF_YAS_EBS単価
        , @仕入_SPCGCD, @仕入_SPCG通貨CD, @仕入_SPCG原価CD, @仕入_SPCG単価
        , @仕入_予備4CD, @仕入_予備4通貨CD, @仕入_予備4原価CD, @仕入_予備4単価
        , @仕入_予備5CD, @仕入_予備5通貨CD, @仕入_予備5原価CD, @仕入_予備5単価
        , @仕入_予備6CD, @仕入_予備6通貨CD, @仕入_予備6原価CD, @仕入_予備6単価
        , @仕入_予備7CD, @仕入_予備7通貨CD, @仕入_予備7原価CD, @仕入_予備7単価
        , @仕入_予備8CD, @仕入_予備8通貨CD, @仕入_予備8原価CD, @仕入_予備8単価
        , @仕入_予備9CD, @仕入_予備9通貨CD, @仕入_予備9原価CD, @仕入_予備9単価
        , @仕入_予備10CD, @仕入_予備10通貨CD, @仕入_予備10原価CD, @仕入_予備10単価
        , @仕入_予備11CD, @仕入_予備11通貨CD, @仕入_予備11原価CD, @仕入_予備11単価
        , @仕入_FreeTime, @仕入_FreeTime備考, @仕入_外貨合計, @仕入_円合計
		--売価更新処理を追加 2025/11/27 Totec-S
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
	    , @売価_D_OFEE2CD, @売価_D_OFEE2通貨CD, @売価_D_OFEE2原価CD, @売価_D_OFEE2単価
	    , @売価_CFSCHGCD, @売価_CFSCHG通貨CD, @売価_CFSCHG原価CD, @売価_CFSCHG単価
	    , @売価_DRSCD, @売価_DRS通貨CD, @売価_DRS原価CD, @売価_DRS単価
	    , @売価_HDCCD, @売価_HDC通貨CD, @売価_HDC原価CD, @売価_HDC単価
	    , @売価_搬出料CD, @売価_搬出料通貨CD, @売価_搬出料原価CD, @売価_搬出料単価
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
	    , @売価_TTS通貨CD, @売価_TTS単価
	    , @売価_BASEFREIGHT通貨CD, @売価_BASEFREIGHT単価
	    , @売価_GRI通貨CD, @売価_GRI単価;
		--売価更新処理を追加 2025/11/27 Totec-E
    END;

--set @errmsg = '8'
--EXECUTE [loopback].[TESTSYSTEM].[dbo].[P_INS_T_SYSTEM_LOG] 1 , @errmsg  ,'' ,''


/*2024/09/11 [WK_見積条件情報]に追加する処理  Nomoto-S */
--    DELETE FROM WK_見積条件情報
--           WHERE 使用ユーザ = @in_tanto
    INSERT INTO WK_見積条件情報
      SELECT @out_run_no
            ,@in_tanto
            ,行NO
            ,条件内容 
        FROM T_見積条件情報
       WHERE 見積NO = @in_mitumori_no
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

