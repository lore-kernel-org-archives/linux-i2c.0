Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797275112;
	b=Tkd/Fs1smBc84V9tcPHujpq5BWjIakDaRSJ1Na1N3S1H7tVZ2yfvBJzpH3mwltTTvb20
	 msuCsDdckeJ4z1XigISggsD0bBBgct83CIZUa4uo3PSm5CxPDzht+QrBtbj9JR3J/J2Sj
	 mIvmFGf3nEwVeRnMN0v4it7KKogNklkbm7Y3jfCmtwWGlkY5SIM3qKY6GVPtjJrZDX2LD
	 rmK2YviFrBmhwHCNRa0SVmYa1WpcFxRnWazEE9oLEzPkl09xWeVk+1HDkvG1urIiBrZV8
	 fmMtZ+b7Rn4jDzgLwW81SWSOMCd51b+hCJHtFTudiXv5caWLC4obPHDKJDnlEJwq76w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275112;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=xUkFPkZ/l/beub1J5lqst9Wr4BjVaDAXVptRWftgIiw=;
	b=SNjCL//fPp7J76nD2RPygna29EeEQcQhdaPR6YIB32kcWkiLGb/FexZt3WherbBGF2HX
	 zo9NZ/OSrE9UAiPU1jucS9ls54ipE7IefuBDDV71ERJSGNGqaKE14PBJHoEd0Pkd5i90n
	 ggGar/B5jeSlKTxwYREL+ajd1Ke0IoEzG9xyeo6Oq5hxeiuJxHQanuccJVXzoUU5sW8tZ
	 tgCoiH9U1M61sJ1Ahhxr+cDymELSAw92XqxFCPJlKid097E+f9J2QfufGbrHKrLrOqsod
	 1623bh9GpMhPQuc2Sg8c7h3MCw2JGM4VC8ZD37uZ4nB1A36Bd/hyRY0x0vR0+MMmohw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=CnZqZaSp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.45
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013045.outbound.protection.outlook.com [40.107.159.45])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FB2C606A31F;
	Mon, 14 Dec 2026 19:05:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FB2C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=CnZqZaSp
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LBbJgAl0mBtJZQMSgbJhC6e0gen0/KNDPMPtiN3dqYnBZ+/9ezIxvCXDCRkKYQ2qWtGNXOiaoSs3K/2Z2RiwCU3hkY6jq4CYExHWUk2+pl0osAbELVxM1GA8bEPTvuRWo8SdPUH+/PT3Udv2cMgj+s52xIj+npdVQOhpp0Pj3xW8pNYibsur7rke18Sa+yeJGrEzat67dKTaG8J1LTsXqPYyNozWyltkWrd1vYODo4nus3fAG2S5nhMO+5p6VEc4WvXNvS6OC3/rbPkiT2cftUn0LWOtd+NOT7faLH+T66uzAOEdhWBEA00WBt2F2Qdh536XWUHRWPqANTTVzcNiWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xUkFPkZ/l/beub1J5lqst9Wr4BjVaDAXVptRWftgIiw=;
 b=Ew/md/628cH9txYhx/SWLQNmkhRW1gQaBFkw8IRk2Zux2FpeuuZuRRS/rRgd/nqOPJNU1LvORAmgGVzCjzXPA/cVxj6BXmflE6cqQIuRwEcAWcQLdSzt4WT5p4ghqGjb29diZngQ0z1hJbSYc+wZsZEeOk7XULzGuUhOTUi/NqwQ7+75Nn1iT+vjmKLXIRUPM3Wq8Q2iXgKlQGNHkmVLUGDPB981uZBHwHQvuboSIekwbL5b3G4avpvts4hYtmH2F0FMdhk7lTPrdrKvKfZgb6KUL+bScNiHs0UUp/7bNYdybV9ZeOLlQ4sxlCzaH+KqqVKz1UQcK/qQ5l+bMKp8tg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xUkFPkZ/l/beub1J5lqst9Wr4BjVaDAXVptRWftgIiw=;
 b=CnZqZaSpDErtlXjmJvPUxXm07Ye5mHXfSEDRx5CuSyFUiLlxaDrEW+v9cNgEHT1m8WyeW7j/8o9MILFhXtZ1RX80nk1fc3a8d6F9H2+uWIVPyTq/PoTZioB/2HaI5kzztR+LdlIRS1sAyyvfB/BY2VST1oB0wceqde9r+4/EcqFNogOv8o6md+rhLyu8aQcc00JpvPIKIOmNHTI1XbNZZj0yRVdJR3uR0o3d409dGcnu4bYRKcig4E+Hbgd8S/dEK1smuKkrak2ihprufP/aIRGI2ywcGmANNZDdzIyIAxa1ldU4O7JbKp6DLZYAMMFCWFoy+hBXmbzyCgolvG6ENQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PAXPR04MB8142.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 19:05:07 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 19:05:07 +0000
Date: Mon, 14 Dec 2026 13:05:00 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Cc: Andi Shyti <andi.shyti@kernel.org>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Qii Wang <qii.wang@mediatek.com>,
	Oleksij Rempel <o.rempel@pengutronix.de>, linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Yao Yuan <yao.yuan@freescale.com>, Wolfram Sang <wsa@kernel.org>,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 4/4] i2c: imx: unmap DMA buffer on transfer timeout
Message-ID: <ayA93BDC35JUmUa8@SMW015318>
References: <20261212004418.25588-1-gianfranco.mariotti94@gmail.com>
 <20261212004418.25588-5-gianfranco.mariotti94@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261212004418.25588-5-gianfranco.mariotti94@gmail.com>
X-ClientProxiedBy: CPH1EPF0000054C.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::657) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PAXPR04MB8142:EE_
X-MS-PublicTrafficType: Email
client-request-id: b5ca731d-a5ea-4371-93b2-662fddcccfee
request-id: 71fc60ff-1276-4c42-b159-08df5a152b22
X-MS-Office365-Filtering-Correlation-Id: 71fc60ff-1276-4c42-b159-08df5a152b22
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|19092799006|18002099003|22082099003|10067099003|261021121427099003|261022105027099003|261026140227099003|261021123027099003|261026121527099003|261028144727099003|261102123227099003|261009223027099003|11063799006|4143699003|56012099006|261009221227099003;
X-Microsoft-Antispam-Message-Info:
	DNDTVSvL3dLUyRpw3t7RVWmqtnGVHTn8QHgZXuEc2t1BRDZlgp0IYODgosVL0OxgERdQP6XIdZEWwFhfcxLjB2m7DqfSQaIkK/j7TYYs7zpxEmMexa1/F5W3raygYrgisUEUcAraDF6hUZECkKM1+AVbYa4KU+hJKlBXOGeEevAI2WxjgptUB+20Iji2JMRU4BM2fk5u1P4flg5QNPnr23XWWZohzYkTl+OrWy14HhwkxHdcIuMU08WeLIWsVzo9a2Nqd5EPjNVzdmCI+pE6Ngjirm+E/VkzgznVMUA6o/yehffuZJ7G/uvvFV95i/914y8CySCiLk38hOWgZO7Qy6pBOQy0S9bTsAAZOICWmvWz/Y979UaZ4/WB/g3iDCH/tY6QCS6atGMj95pbjR/FrdgihQr7M4rOck40cYN0XMEU3JlLbXPoA29T7cOnr0L+KIkR/Rl2KoJY6t6o2bFaJlefyTcXeBgq2UieOb1xRqnklN+Pa2AikfS3W7xJ1FAjZyHx/UTXU833rbdi2vcKy8UvDcXunRpy4SKZGhYLM/zI5blexZ/IF6fPNA8ZzaxcsypQS2ZKgn24bxmJ/qbG/2Ohr82DbiC6a/ta010WDjEyv5DlHXAYkEhkXf75ybg9TnXEVaknOvNymo0aCsMNNEvp82/uLheBHrYFHXUCy5I=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(19092799006)(18002099003)(22082099003)(10067099003)(261021121427099003)(261022105027099003)(261026140227099003)(261021123027099003)(261026121527099003)(261028144727099003)(261102123227099003)(261009223027099003)(11063799006)(4143699003)(56012099006)(261009221227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?rVZCUrqJjqilj16iuF/WIy2CDNhJL6Uz0aVDAG6JSV1CtH16IRdFBgbMv8cM?=
 =?us-ascii?Q?k7CFVqQSnXNSPL0W8+tOmuFA/j8H09vRHakh3HBYCKCHKauoQI5FgLv77qh2?=
 =?us-ascii?Q?XJcXxWfZkBrKoJ3US/5BNbrK01f7+mHR2CUsxtJLxa5j4Bjz2ZtkLEwp0TO6?=
 =?us-ascii?Q?Wom4G2TsUkWj/rKCn+l5p7ffeh/eSQgZP48oJVJ2KTgsOn7T7TJ5j2Qdmgsc?=
 =?us-ascii?Q?PqhoZmdkYfOYUv7G6GPxEN4jFVUyNbsq6W4cTS0F7mhisQaytREF9EMeYZen?=
 =?us-ascii?Q?4QyPpvSut2xbiuhWCaPXxjhV9vWPLmi3l1UgEonLDO16asjmL4vyk9NRpdNN?=
 =?us-ascii?Q?2UeCRAI2ETvqVm1HvGoWspXp0Xhewn9XobR4mZlKwP42qqcXtgx7iJLEcv3I?=
 =?us-ascii?Q?NxeC1Xu4rrjOCdjB3OuuEO7pzPDcf8PT0cVbInMau/CgkKdh5LCTkoHpJwwM?=
 =?us-ascii?Q?vNGFjlY1Q1lVmZ6u900ENEfsyrXlAdUwnoEZK4J+2JH5lZVZFfTl8OqXqh3j?=
 =?us-ascii?Q?WwsXGl/EDw61zMIO2nZYJIurLKkR0l8lodI9MRjI8L9As4gy4lbaNdS5WWcw?=
 =?us-ascii?Q?L2ZvBd5wl9zV7zG4Kd8FT02y0rIVY+6et9/Xqthx43+WF4osje5V5vYubO5r?=
 =?us-ascii?Q?GpvYdtGSqNF3aweJ45J+MrJJ570wxnYwSoGf2I7Iz219n+7ij0AtSmA0Qmu2?=
 =?us-ascii?Q?u1UGb8euMhtmxeQZt6QLpj7FBt9v2Tgg35c8R4Re4Ot0xxVbarP7gvoMsHYu?=
 =?us-ascii?Q?3U55VmiwBBQ58ywdAvgo3xBTD0Qu+At75B2StvKX1+gaEbueOz+8eh3ocCpu?=
 =?us-ascii?Q?WKzEiRHzzLqGgZnLucUFG0fuawjGpsp4l+hUDOqAjIbGXUquWJ0CpRNWdyip?=
 =?us-ascii?Q?Cf/DnkIjt42SF6K15fZgcSOJeL6vu9UA0rmr6hDfkTdFAogI+LHRcoQCzb1V?=
 =?us-ascii?Q?xt5pyq2c55MsYwTja147H1AsfMUx5tZYz+g/NxbrMec7Y/gGEFTe9+1KaQra?=
 =?us-ascii?Q?tJnfIMCSNUS0ykyrc9GWlbv4GjEGpYXKiJ3YgoaX6/F4uwYbaLohqlrusCRC?=
 =?us-ascii?Q?eTn17HoQxZbMIs7uRxTa5gVoypxtobbJJjYNQvy1+RwvC6bLpZgN4mSIVlLT?=
 =?us-ascii?Q?hjbYyz+Haelg2cCUiQBKtohLhB4iEJ73dK9LWJtQkAhBVEGxoJtoNQuZrFa0?=
 =?us-ascii?Q?a+3owVpbzv+1x7oX/wOsA2EUeZu8hl8IKZqZdrtwCH8z+RYk15X5q6OKP5t1?=
 =?us-ascii?Q?V1TTCV7wR8ecfzPiewzU7K5cUFA9X89sp89NI4pKoRxal6+3oo9p4/ItiySF?=
 =?us-ascii?Q?sqr4bdrnOi3q4V2CnKsk9EjCByanKN6zS9u7cmy0zFG8Xtio5YoiW2lo0gYb?=
 =?us-ascii?Q?ZtXCpXpo/MJIUux1e+gU4XwjUSUL7xdRlOY0tIedMRsKseolTdL2KrOZy1fY?=
 =?us-ascii?Q?Yi45crSXgPZ0kvsBzvapijLJEuaRhk+udvlg1SE2FCdcrCb0GbgvoRZANI/T?=
 =?us-ascii?Q?Nb9Tvu6chU9CNHV+07BoXciPrgqECFaPWpfnJBFkJEheq+YkYuqsfVgf/e42?=
 =?us-ascii?Q?lKXqnvynRomnQPPtiEBoF6bSkIGebdwTxQo1CaHCI9vji8TrIvmeCW2hxZcb?=
 =?us-ascii?Q?U5zdXfUq95euV4A7WxXHzYr98kdgAMPBH6RLiNyLpuib4To7SCHfgMcmsB0N?=
 =?us-ascii?Q?bRiNhaIx8B/kHzKg89g3iSWfSMHnlKsqlhg9cYFC8U8P2ntzqOiTzOK7ykqO?=
 =?us-ascii?Q?JawZQMfhe1U7wMO7CHbocMvm5sQuJ+Qgds7mBgiRdX5ChdpFDun3?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 71fc60ff-1276-4c42-b159-08df5a152b22
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 19:05:07.6651
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: M+6cyMtdb/+LEYxMXbTuVguYBucv9P464gAZ8UEGq16KDzYNxKz8TkuBZshsE6CvR2dIQ6g5+QI5nm0v41ZXDn8uu5IWCws1e46d2Z3TZMbp9vwJFLZ2Zn8udo0WnrPP
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB8142

On Sat, Dec 12, 2026 at 01:44:16AM +0100, Gianfranco Mariotti wrote:
> [You don't often get email from gianfranco.mariotti94@gmail.com. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
> When wait_for_completion_timeout() times out in i2c_imx_dma_write() or
> i2c_imx_dma_read(), dmaengine_terminate_sync() cancels the pending
> descriptor without invoking i2c_imx_dma_callback(), leaking the
> dma_map_single() mapping (and any SWIOTLB bounce slot).
>
> Move dma_unmap_single() out of i2c_imx_dma_callback() into
> i2c_imx_dma_write() and i2c_imx_dma_read() after
> wait_for_completion_timeout() (and after dmaengine_terminate_sync() on
> timeout) so the mapping is always released exactly once.
>
> Fixes: ce1a78840ff7 ("i2c: imx: add DMA support for freescale i2c driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/i2c/busses/i2c-imx.c | 18 ++++++++++++------
>  1 file changed, 12 insertions(+), 6 deletions(-)
>
> diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
> index 89f2b764bbc49..45c6b200ceba4 100644
> --- a/drivers/i2c/busses/i2c-imx.c
> +++ b/drivers/i2c/busses/i2c-imx.c
> @@ -469,8 +469,6 @@ static void i2c_imx_dma_callback(void *arg)
>         struct imx_i2c_struct *i2c_imx = (struct imx_i2c_struct *)arg;
>         struct imx_i2c_dma *dma = i2c_imx->dma;
>
> -       dma_unmap_single(dma->chan_using->device->dev, dma->dma_buf,
> -                       dma->dma_len, dma->dma_data_dir);
>         complete(&dma->cmd_complete);
>  }
>
> @@ -1220,10 +1218,14 @@ static int i2c_imx_dma_write(struct imx_i2c_struct *i2c_imx,
>         time_left = wait_for_completion_timeout(
>                                 &i2c_imx->dma->cmd_complete,
>                                 msecs_to_jiffies(DMA_TIMEOUT));
> -       if (time_left == 0) {
> +       if (time_left == 0)
>                 dmaengine_terminate_sync(dma->chan_using);
> +
> +       dma_unmap_single(dma->chan_using->device->dev, dma->dma_buf,
> +                        dma->dma_len, dma->dma_data_dir);
> +
> +       if (time_left == 0)
>                 return -ETIMEDOUT;
> -       }
>
>         /* Waiting for transfer complete. */
>         while (1) {
> @@ -1324,10 +1326,14 @@ static int i2c_imx_dma_read(struct imx_i2c_struct *i2c_imx,
>         time_left = wait_for_completion_timeout(
>                                 &i2c_imx->dma->cmd_complete,
>                                 msecs_to_jiffies(DMA_TIMEOUT));
> -       if (time_left == 0) {
> +       if (time_left == 0)
>                 dmaengine_terminate_sync(dma->chan_using);
> +
> +       dma_unmap_single(dma->chan_using->device->dev, dma->dma_buf,
> +                        dma->dma_len, dma->dma_data_dir);
> +
> +       if (time_left == 0)
>                 return -ETIMEDOUT;
> -       }
>
>         /* waiting for transfer complete. */
>         while (1) {
> --
> 2.25.1
>
>
