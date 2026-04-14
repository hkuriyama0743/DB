USE [TestFG]
GO

/****** Object:  Table [dbo].[T_粗利明細情報]    Script Date: 2025/01/14 17:27:54 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[T_粗利明細情報](
	[処理日] [nvarchar](8) NOT NULL,
	[見積NO] [nvarchar](14) NOT NULL,
	[管理NO] [nvarchar](36) NOT NULL,
	[担当者CD] [nvarchar](30) NULL,
	[処理区分] [nvarchar](1) NULL,
	[成約NO] [nvarchar](12) NOT NULL,
	[成約NO枝番] [nvarchar](4) NOT NULL,
	[成約NO行] [nvarchar](2) NOT NULL,
	[貨物区分] [nvarchar](1) NULL,
	[契約顧客区分] [nvarchar](1) NULL,
	[請求先CD] [nvarchar](9) NULL,
	[成約先状況1] [nvarchar](50) NULL,
	[成約先状況2] [nvarchar](50) NULL,
	[成約先状況3] [nvarchar](50) NULL,
	[成約先状況4] [nvarchar](50) NULL,
	[成約先状況5] [nvarchar](50) NULL,
	[成約先状況6] [nvarchar](50) NULL,
	[作業形態CD] [nvarchar](4) NULL,
	[荷主CD] [nvarchar](10) NULL,
	[契約期間開始日] [date] NULL,
	[契約期間終了日] [date] NULL,
	[発地CD] [nvarchar](5) NULL,
	[船社CD] [nvarchar](3) NULL,
	[ルートCD] [nvarchar](5) NULL,
	[着地CD] [nvarchar](5) NULL,
	[請求項目CD] [nvarchar](4) NULL,
	[請求項目通貨CD] [nvarchar](4) NULL,
	[請求項目単位CD] [nvarchar](4) NULL,
	[請求項目単価] [decimal](12, 0) NULL,
	[備考] [nvarchar](100) NULL,
	[運送形態CD] [nvarchar](4) NULL,
	[発地2CD] [nvarchar](5) NULL,
	[発地2住所] [nvarchar](100) NULL,
	[着地2CD] [nvarchar](5) NULL,
	[着地2住所] [nvarchar](100) NULL,
	[CHARGECD1] [nvarchar](4) NULL,
	[CHARGE通貨単位CD1] [nvarchar](4) NULL,
	[CHARGE単位CD1] [nvarchar](4) NULL,
	[CHARGE単価1] [decimal](12, 0) NULL,
	[CHARGECD2] [nvarchar](4) NULL,
	[CHARGE通貨単位CD2] [nvarchar](4) NULL,
	[CHARGE単位CD2] [nvarchar](4) NULL,
	[CHARGE単価2] [decimal](12, 0) NULL,
	[CHARGECD3] [nvarchar](4) NULL,
	[CHARGE通貨単位CD3] [nvarchar](4) NULL,
	[CHARGE単位CD3] [nvarchar](4) NULL,
	[CHARGE単価3] [decimal](12, 0) NULL,
	[CHARGECD4] [nvarchar](4) NULL,
	[CHARGE通貨単位CD4] [nvarchar](4) NULL,
	[CHARGE単位CD4] [nvarchar](4) NULL,
	[CHARGE単価4] [decimal](12, 0) NULL,
	[CHARGECD5] [nvarchar](4) NULL,
	[CHARGE通貨単位CD5] [nvarchar](4) NULL,
	[CHARGE単位CD5] [nvarchar](4) NULL,
	[CHARGE単価5] [decimal](12, 0) NULL,
	[CHARGECD6] [nvarchar](4) NULL,
	[CHARGE通貨単位CD6] [nvarchar](4) NULL,
	[CHARGE単位CD6] [nvarchar](4) NULL,
	[CHARGE単価6] [decimal](12, 0) NULL,
	[CHARGECD7] [nvarchar](4) NULL,
	[CHARGE通貨単位CD7] [nvarchar](4) NULL,
	[CHARGE単位CD7] [nvarchar](4) NULL,
	[CHARGE単価7] [decimal](12, 0) NULL,
	[CHARGECD8] [nvarchar](4) NULL,
	[CHARGE通貨単位CD8] [nvarchar](4) NULL,
	[CHARGE単位CD8] [nvarchar](4) NULL,
	[CHARGE単価8] [decimal](12, 0) NULL,
	[CHARGECD9] [nvarchar](4) NULL,
	[CHARGE通貨単位CD9] [nvarchar](4) NULL,
	[CHARGE単位CD9] [nvarchar](4) NULL,
	[CHARGE単価9] [decimal](12, 0) NULL,
	[CHARGECD10] [nvarchar](4) NULL,
	[CHARGE通貨単位CD10] [nvarchar](4) NULL,
	[CHARGE単位CD10] [nvarchar](4) NULL,
	[CHARGE単価10] [decimal](12, 0) NULL,
	[CHARGECD11] [nvarchar](4) NULL,
	[CHARGE通貨単位CD11] [nvarchar](4) NULL,
	[CHARGE単位CD11] [nvarchar](4) NULL,
	[CHARGE単価11] [decimal](12, 0) NULL,
	[CHARGECD12] [nvarchar](4) NULL,
	[CHARGE通貨単位CD12] [nvarchar](4) NULL,
	[CHARGE単位CD12] [nvarchar](4) NULL,
	[CHARGE単価12] [decimal](12, 0) NULL,
	[CHARGECD13] [nvarchar](4) NULL,
	[CHARGE通貨単位CD13] [nvarchar](4) NULL,
	[CHARGE単位CD13] [nvarchar](4) NULL,
	[CHARGE単価13] [decimal](12, 0) NULL,
	[CHARGECD14] [nvarchar](4) NULL,
	[CHARGE通貨単位CD14] [nvarchar](4) NULL,
	[CHARGE単位CD14] [nvarchar](4) NULL,
	[CHARGE単価14] [decimal](12, 0) NULL,
	[CHARGECD15] [nvarchar](4) NULL,
	[CHARGE通貨単位CD15] [nvarchar](4) NULL,
	[CHARGE単位CD15] [nvarchar](4) NULL,
	[CHARGE単価15] [decimal](12, 0) NULL,
	[CHARGECD16] [nvarchar](4) NULL,
	[CHARGE通貨単位CD16] [nvarchar](4) NULL,
	[CHARGE単位CD16] [nvarchar](4) NULL,
	[CHARGE単価16] [decimal](12, 0) NULL,
	[CHARGECD17] [nvarchar](4) NULL,
	[CHARGE通貨単位CD17] [nvarchar](4) NULL,
	[CHARGE単位CD17] [nvarchar](4) NULL,
	[CHARGE単価17] [decimal](12, 0) NULL,
	[CHARGECD18] [nvarchar](4) NULL,
	[CHARGE通貨単位CD18] [nvarchar](4) NULL,
	[CHARGE単位CD18] [nvarchar](4) NULL,
	[CHARGE単価18] [decimal](12, 0) NULL,
	[CHARGECD19] [nvarchar](4) NULL,
	[CHARGE通貨単位CD19] [nvarchar](4) NULL,
	[CHARGE単位CD19] [nvarchar](4) NULL,
	[CHARGE単価19] [decimal](12, 0) NULL,
	[CHARGECD20] [nvarchar](4) NULL,
	[CHARGE通貨単位CD20] [nvarchar](4) NULL,
	[CHARGE単位CD20] [nvarchar](4) NULL,
	[CHARGE単価20] [decimal](12, 0) NULL,
	[TTS通貨CD] [nvarchar](4) NULL,
	[TTS単価] [decimal](12, 0) NULL,
	[BASEFREIGHT通貨CD] [nvarchar](4) NULL,
	[BASEFREIGHT単価] [decimal](12, 0) NULL,
	[GRI通貨CD] [nvarchar](4) NULL,
	[GRI単価] [decimal](12, 0) NULL,
	[FREETIME] [nvarchar](10) NULL,
	[FREETIME備考] [nvarchar](100) NULL,
	[合計概算] [decimal](12, 0) NULL,
	[粗利] [decimal](12, 0) NULL,
	[粗利率] [decimal](5, 2) NULL,
	[サーチャージ改定日] [date] NULL,
	[D_O_CHARGECD] [nvarchar](4) NULL,
	[D_O_CHARGE通貨単位CD] [nvarchar](4) NULL,
	[D_O_CHARGE単位CD] [nvarchar](4) NULL,
	[D_O_CHARGE単価] [decimal](12, 0) NULL,
	[連携状態FLG] [nvarchar](1) NULL,
	[BAY連携最終更新日時] [datetime] NULL,
	[FGC_Creator] [nvarchar](500) NULL,
	[FGC_CreateDate] [datetime] NULL,
	[FGC_LastModifier] [nvarchar](500) NULL,
	[FGC_LastModifyDate] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[処理日] ASC,
	[見積NO] ASC,
	[管理NO] ASC,
	[成約NO] ASC,
	[成約NO枝番] ASC,
	[成約NO行] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'処理日' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'処理日'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'見積NO' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'見積NO'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'管理NO' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'管理NO'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'担当者CD' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'担当者CD'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'処理区分' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'処理区分'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'成約NO' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'成約NO'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'成約NO枝番' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'成約NO枝番'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'成約NO行' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'成約NO行'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'貨物区分' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'貨物区分'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'契約顧客区分' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'契約顧客区分'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'請求先CD' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'請求先CD'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'成約先状況1' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'成約先状況1'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'成約先状況2' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'成約先状況2'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'成約先状況3' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'成約先状況3'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'成約先状況4' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'成約先状況4'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'成約先状況5' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'成約先状況5'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'成約先状況6' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'成約先状況6'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'作業形態CD' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'作業形態CD'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'荷主CD' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'荷主CD'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'契約期間開始日' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'契約期間開始日'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'契約期間終了日' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'契約期間終了日'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'発地CD' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'発地CD'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'船社CD' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'船社CD'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'ルートCD' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'ルートCD'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'着地CD' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'着地CD'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'請求項目CD' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'請求項目CD'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'請求項目通貨CD' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'請求項目通貨CD'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'請求項目単位CD' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'請求項目単位CD'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'請求項目単価' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'請求項目単価'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'備考' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'備考'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'運送形態CD' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'運送形態CD'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'発地2CD' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'発地2CD'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'発地2住所' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'発地2住所'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'着地2CD' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'着地2CD'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'着地2住所' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'着地2住所'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGECD1' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGECD1'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGE通貨単位CD1' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGE通貨単位CD1'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGE単位CD1' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGE単位CD1'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGE単価1' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGE単価1'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGECD2' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGECD2'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGE通貨単位CD2' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGE通貨単位CD2'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGE単位CD2' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGE単位CD2'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGE単価2' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGE単価2'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGECD3' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGECD3'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGE通貨単位CD3' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGE通貨単位CD3'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGE単位CD3' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGE単位CD3'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGE単価3' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGE単価3'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGECD4' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGECD4'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGE通貨単位CD4' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGE通貨単位CD4'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGE単位CD4' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGE単位CD4'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGE単価4' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGE単価4'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGECD5' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGECD5'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGE通貨単位CD5' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGE通貨単位CD5'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGE単位CD5' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGE単位CD5'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGE単価5' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGE単価5'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGECD6' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGECD6'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGE通貨単位CD6' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGE通貨単位CD6'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGE単位CD6' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGE単位CD6'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGE単価6' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGE単価6'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGECD7' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGECD7'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGE通貨単位CD7' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGE通貨単位CD7'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGE単位CD7' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGE単位CD7'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGE単価7' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGE単価7'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGECD8' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGECD8'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGE通貨単位CD8' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGE通貨単位CD8'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGE単位CD8' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGE単位CD8'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGE単価8' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGE単価8'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGECD9' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGECD9'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGE通貨単位CD9' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGE通貨単位CD9'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGE単位CD9' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGE単位CD9'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGE単価9' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGE単価9'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGECD10' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGECD10'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGE通貨単位CD10' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGE通貨単位CD10'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGE単位CD10' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGE単位CD10'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGE単価10' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGE単価10'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGECD11' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGECD11'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGE通貨単位CD11' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGE通貨単位CD11'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGE単位CD11' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGE単位CD11'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGE単価11' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGE単価11'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGECD12' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGECD12'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGE通貨単位CD12' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGE通貨単位CD12'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGE単位CD12' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGE単位CD12'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGE単価12' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGE単価12'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGECD13' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGECD13'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGE通貨単位CD13' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGE通貨単位CD13'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGE単位CD13' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGE単位CD13'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGE単価13' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGE単価13'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGECD14' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGECD14'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGE通貨単位CD14' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGE通貨単位CD14'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGE単位CD14' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGE単位CD14'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGE単価14' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGE単価14'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGECD15' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGECD15'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGE通貨単位CD15' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGE通貨単位CD15'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGE単位CD15' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGE単位CD15'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGE単価15' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGE単価15'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGECD16' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGECD16'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGE通貨単位CD16' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGE通貨単位CD16'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGE単位CD16' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGE単位CD16'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGE単価16' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGE単価16'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGECD17' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGECD17'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGE通貨単位CD17' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGE通貨単位CD17'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGE単位CD17' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGE単位CD17'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGE単価17' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGE単価17'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGECD18' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGECD18'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGE通貨単位CD18' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGE通貨単位CD18'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGE単位CD18' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGE単位CD18'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGE単価18' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGE単価18'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGECD19' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGECD19'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGE通貨単位CD19' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGE通貨単位CD19'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGE単位CD19' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGE単位CD19'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGE単価19' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGE単価19'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGECD20' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGECD20'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGE通貨単位CD20' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGE通貨単位CD20'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGE単位CD20' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGE単位CD20'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'CHARGE単価20' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'CHARGE単価20'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'TTS通貨CD' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'TTS通貨CD'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'TTS単価' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'TTS単価'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'BASEFREIGHT通貨CD' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'BASEFREIGHT通貨CD'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'BASEFREIGHT単価' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'BASEFREIGHT単価'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'GRI通貨CD' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'GRI通貨CD'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'GRI単価' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'GRI単価'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'FREETIME' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'FREETIME'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'FREETIME備考' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'FREETIME備考'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'合計概算' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'合計概算'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'粗利' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'粗利'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'粗利率' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'粗利率'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'サーチャージ改定日' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'サーチャージ改定日'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'D_O_CHARGECD' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'D_O_CHARGECD'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'D_O_CHARGE通貨単位CD' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'D_O_CHARGE通貨単位CD'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'D_O_CHARGE単位CD' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'D_O_CHARGE単位CD'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'D_O_CHARGE単価' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'D_O_CHARGE単価'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'FGC_Creator' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'FGC_Creator'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'FGC_CreateDate' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'FGC_CreateDate'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'FGC_LastModifier' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'FGC_LastModifier'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'FGC_LastModifyDate' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報', @level2type=N'COLUMN',@level2name=N'FGC_LastModifyDate'
GO

EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'T_粗利明細情報' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'T_粗利明細情報'
GO


