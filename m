Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797275417;
	b=3/3mPv431hV8k9TtP7UBcK1jXN3VLB/V7fR/E5S75IOIqqn+g24aMrDML+7i4iQlYILF
	 F2mgzAoqlcbdbasBjvRyGyO88SoZagrZFugjG9jLotI+PfMMZTGUn2BEq6gEmnruN1F0v
	 LlJbTKcjsekVR2pRlO2lcb3yd/b7OK7q5a869HxixBJsDLVcvpzTfMFkMg6IuAroZEoaF
	 3oki6htXhXaERylEdnJZ0g+B4YDXDjjqdyXQiZcz4GVHc8VPlxlgpQjV7cQt44L4RBWhH
	 kfLEBlguCF8SwLk1F1iosolU6agojAw1M82v5t+RhZbss/82f7tWGEpyFJPupSAqGYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275417;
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
	bh=PSKmE8N+2SD4PBAGFHNu3nLhoLLB8hSAF6UznjeXxlY=;
	b=vaPLyQEZ2mAd9c037PO5KT95qRuv8azQTlmBCTBi6a+gz9PimymRTA8c8Q/brO9XYVYl
	 J13CuEZH7pDyvl0DprCTK2G83wXCy3xTA9serWnhu6gQQ1HQy1SR20eeYt1qc5XFRTTct
	 /59l0M1LdxA6ZHMHXxhOpT1UUkHRFDzKVEUi4ilAJGLbXKjz8v62ATm9KeJALjfwkSj5y
	 xYsGignMvGsoOZvgi4iSezMaiw8Lr2Rxa06HXyLI/t0jkjU4zilXYOBdTM2B9d0tZkes6
	 IZncgv6hZptmLqcuy5c+CozpZ4OolJrf3nMC4jPmTkUfLi+6kRI261JO6Lnbv4DHrNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=G2c4w8TI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.19
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010019.outbound.protection.outlook.com [52.101.84.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B83D606A31D;
	Mon, 14 Dec 2026 19:10:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B83D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=G2c4w8TI
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=d8fz2PRKnFc7ohQ7ko/M1RuoDVZkYZEqORLQ2IsYjdOig3A7H2y3MBXYzKFSPjI5yhJnatCf/NiKvvZZEdhlrWciJno+FxF0ukTsgqIk4/zZZiyLY/1byxRbTs/eTuBKIXpEACAq3CVDX3FHPcPTxqph2+Bwr11HqlNzQQa+1yJoEtLZMTvfd/52EKGhGz7SNXdR617TaX8Y/GyPb7+GclzXHjqlSOlGU8mm1AEGm3dje7PByt8FSwZYCzZpPQQYSxB4iML6DGgav8uGYHph06bn+3BeGkeIkR8PfNrMBCL2fNKRHJ1LtifaHqvImmPQLbVN8nHP+UfU7qSVkcrzrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PSKmE8N+2SD4PBAGFHNu3nLhoLLB8hSAF6UznjeXxlY=;
 b=uW/yZu2hWaIDthCdR0yOD3iwtDzK7KItt9pjQazJD+N8BUsP+COpKnC6ADqLAKiUO6iZIpp3oIxCEcJ2darrDBB6d4sqY5YN7dQXWb62XxxZihMRcozUNkK3vwLUjWemF+ewCiKroVvqWSkHxMc8fT1Uky3I59B3Lp1IJJO8H4e0BmWgVQhhdPfkbWeswRjureotGtPYKuWhdfhsV1S8O6q0OFXBORHk+6wG+jUPkBKWcCYREyalDwZ6e2OF9e+Fb6raEqlmA0aTa/J95T4ceGjajXsB+HgEIjCRwRiVs4rI0SbwS/JB8rgXrjkxbYml+EKPSaHN/r3j8crTzaIYTw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PSKmE8N+2SD4PBAGFHNu3nLhoLLB8hSAF6UznjeXxlY=;
 b=G2c4w8TI3F3BYEpk1jtcQMbI8PLRl80vbLVbKgKQ5LdHXtE90JgO3PRKZ3GpdiwczWyWm8TvhwfDxrka7fHmw54Zt1i0IK9vHY1jioI5YnBP4xKKUvkl+jr9bsI4SPIa9JichQvndLQM2GsjLG8+cqOREdJFGtPtT6AJC2mi42tM8Mp2Ok+PaiAlETMj/E1+vYFt4UcJ8oSyaOWhYJzopQPX7qy3JO8ka4qAURFjJR6+A68C13PrPgupDhDrhIWjUX7+K6BotsEbIR9v8IjuePQZHjF1G5o/YHAAwlHb96WTOFt9MsMnP7w5H+/nEJ2uJ/LlJOZ/uyHysN3ebtxgKw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PA4PR04MB9486.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 19:10:11 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 19:10:02 +0000
Date: Mon, 14 Dec 2026 13:09:52 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Cc: Andi Shyti <andi.shyti@kernel.org>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Qii Wang <qii.wang@mediatek.com>,
	Oleksij Rempel <o.rempel@pengutronix.de>, linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org, Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, Marek Vasut <marex@denx.de>,
	Wolfram Sang <wsa@kernel.org>,
	Matthias Schiffer <matthias.schiffer@ew.tq-group.com>,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 2/4] i2c: mxs: terminate and unmap DMA before releasing
 bounce buffer
Message-ID: <ayA_ADcg9f40BdiI@SMW015318>
References: <20261212004418.25588-1-gianfranco.mariotti94@gmail.com>
 <20261212004418.25588-3-gianfranco.mariotti94@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261212004418.25588-3-gianfranco.mariotti94@gmail.com>
X-ClientProxiedBy: PH7PR03CA0011.namprd03.prod.outlook.com
 (2603:10b6:510:339::12) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PA4PR04MB9486:EE_
X-MS-PublicTrafficType: Email
client-request-id: 078a8300-d0e5-4558-8763-ff097d96b9e8
request-id: b89f88f9-2559-48f1-7ee9-08df5a15daab
X-MS-Office365-Filtering-Correlation-Id: b89f88f9-2559-48f1-7ee9-08df5a15daab
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|19092799006|376014|1800799024|23010399003|366016|56012099006|11063799006|4143699003|261009221227099003|261009223027099003|22082099003|18002099003|261028144727099003|261102123227099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	rvhq+HZPDAyMaejkd90DPJRzu3d2xyPaVEZfEGLy+dmMBNyPqTu019t7OTqS5cqRyT+oBTXq5RcNb4wRoOhh9xAu6cDhzLfX7QUBcNIlNL/X2s4+oEYnVScRnVIsAaglG05wCiwnGBhc/xYj9+J9omVk4R44DSY+x0TA4vI67Tw2k31BQY5TpeMH1bNwWkeNdekXQLciWO3jpg/wknYW9MWPtMdhgW3xyl0v05fsfdVNVDSChRdGBfdNwTcPUvEnlNuTev5Rm5ivVbCxu/LEo7CUygAVGR+S+VtQUzjT2NcbRMgp6PGoqYvYd2cAu0WdaiFDPTyN7+GnrZatTiEA/oK7iT142L881cJZ0eGN4lNUr3WBYMZdAZvZs5FB7c56dQMh3dZImwzPppYb7AwkaPtvsBLZRjxAJhtPjNg1H4TRlwiJo9sMS4N2sIYd1FZDRrBMtUY52rRyo5kLzb0DhEJ/PcNyoRDt9xQYC+/FH7IsuxJsElKQsUssgJzLeryN9bpXmKCK9hq9DElYdtzg88536PXgGGXedHc4p5ZKGYL/Czor6SpznDyxO6bsiVsDNiCDPFxLpr8cr9yBgeB+0pAnIkM6eZ7H155F9l52JO8SL1Pn3ujPkJUnj2YtSZD2sw9KvY5+1WKDgqa185VqGvWj/fcAwgYizXBjomAX5l4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(19092799006)(376014)(1800799024)(23010399003)(366016)(56012099006)(11063799006)(4143699003)(261009221227099003)(261009223027099003)(22082099003)(18002099003)(261028144727099003)(261102123227099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?6jLcWyUYteBSndMwGUvVmIKu4zCyoY8k/xozRObZiGaVmAX2+zgp1gbAYO/5?=
 =?us-ascii?Q?rtRjMC/j0qrRuFWFK/fpgttaB2DkWadQ1ncMH7KVO58QuudYZ05dpc21Kk5l?=
 =?us-ascii?Q?7btZ/YuOv3lxwIZtuamGNWFyl5iUiV2O8P2UF1MqdCy0gbeHJskWi+4Q1tQw?=
 =?us-ascii?Q?OFJT8pZBTvJFAFMad0FtmZBVKNSJgbsZdb9I/mk2KCB/NYUjkTEEDqLxqA5C?=
 =?us-ascii?Q?vO0qsgTYQzjtB9dZcYuFExit4gKtMpDBxpZTg6HC9FiNwMNkZ48V5s/QoQJ7?=
 =?us-ascii?Q?LZyeBHO28kHdky6tgR1pU21zUj47/RqXgiNz7dd6Kh18pGpGqmHC3YBqulWe?=
 =?us-ascii?Q?mmMR5p70mefSedeNjtPzg+hKeuQo8XkW07b+JQkdpcJMf/UrwnDBHSdnfXt8?=
 =?us-ascii?Q?ekrX5mOjZ65KtQELn6dcTjhNnVFLi+r68kqbQzdKQtT4z2tq8j5AxjKe1uxY?=
 =?us-ascii?Q?YrSymnQ3zKQAzB5dwukDRGFX5BysohruRlGnT4t9gJStkYMtPAlF7ZKxb5zm?=
 =?us-ascii?Q?9RC2W2Z6iU1JhovOFE3XasX6YNqP/qzkuX9sNhF4umynlhJeJfXJQLSQmaqP?=
 =?us-ascii?Q?gHGg35rdZ9yAbgKFpgue2Tb71HXvlOXQ8Zt6pG0R2r9BJFarjwAjsLy+iayV?=
 =?us-ascii?Q?L0x5UJN4Pv7bbTX6SP+UyzMCygzszvk2JG6yZwTQDmbOovkPMq1SRzaBcxJj?=
 =?us-ascii?Q?LDvYVi3peSY2NlKvr+9/xcMtAekRF7hH4JKQuIzY9PGSJgLATRLtzolrLIjO?=
 =?us-ascii?Q?RoFPREzgN3RkkPEHcWrAdye/ye4qPV/hKl61S6Ioz9QigrsKhcAsXwJSxIfb?=
 =?us-ascii?Q?1dtJVEgnfNtqNh3Hr57GSFByrOrwkL/DUaeviMU7GZnxRAUVw0TU1wSLFR9R?=
 =?us-ascii?Q?p23jtRwr/W/XTFu6+Bt4nJ5k3O5dA5PBdLOy6GAKGzV7zMIbGmgr2DmZgjni?=
 =?us-ascii?Q?D9AqDDK+e68WnL1rACVhYpJ56xuhV7i3L0Wx+yzAfzqt20PtLs9UhdeUK2Mi?=
 =?us-ascii?Q?AAf+9pe5PNzglg91ZAD4Fhw+DSmF3WISw6rZfQK1bFtWDtoqsObxK4/WRrmS?=
 =?us-ascii?Q?YvRMMsktpus8R1x/rttJXLgl+Y1+EWUjnS8PTGDRceKlRqGEVKOiLRhnPrU9?=
 =?us-ascii?Q?UNZfe4/Al6mYN5zhnG9BJyjs6hNagsUN1oX905NbFXGi4WAAESzbGhT6INoc?=
 =?us-ascii?Q?9c9HTy8Igi2TjLwv+KCOfMFgDZK3UmnyYcuNOSxKzdL41QtqQUlOMLLK+sKI?=
 =?us-ascii?Q?WgwoiZFMl3d9bWALK2EiSyfral1/HbBiPCOSb1sSKD9zmWCWdCZb2MJxINo4?=
 =?us-ascii?Q?F7TF14G0b9XVljlfQBaufQPOZzlkKs6yWr3QV8Ale3m3ilS8VUJq2zU+jgUB?=
 =?us-ascii?Q?Qtcr+Q4P2U6EZwO6LrGQ9x62WvFovc9PNnR0A7ZonjZuoA1bs4HoSFUpGn4I?=
 =?us-ascii?Q?SeT+nwFPUeqxDXsvTfbPm761+VVJreixouNVt+rpIq5foe1BVqK2uApX5OEq?=
 =?us-ascii?Q?GvVSeQxGJoT1Md1K3coKzzcOGos6lhRSTQOH6DHl2htx7uYIOK5kYCVEbhE0?=
 =?us-ascii?Q?rkMd8siQGOIADplC1dHOoYX3/t8UMWwvjXDIv7d1hA7OOSbPfqdagtYLXJ3P?=
 =?us-ascii?Q?fgrv1NsthdrQftgzuQI/EUIo50AEg1H6T9ObGSVNvYg8XTA1nwZWqCrLKnuj?=
 =?us-ascii?Q?QDCOqf//EsFDsby8lEpw80ws5NzGmP0bGcO+zNUX1cTxQ3PjOz8fLWxf+GWM?=
 =?us-ascii?Q?OPVyZlz3IrPZlOS+95BCE+J1v/8RuUvgODUhCIyPAIrJQNLU/13b?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b89f88f9-2559-48f1-7ee9-08df5a15daab
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 19:10:02.1778
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PpGCaSH8OpHZRus8BRDM3FtP+3nFKuEWcsKtBn1k4u8MhES8CmlD7aZZcGSbIXAHUAweVg+SDcfraIeVRtuGbHgIr919DJ+6lucygM3zS8dJdPKttmpLNMawg9mKP89Y
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA4PR04MB9486

On Sat, Dec 12, 2026 at 01:44:14AM +0100, Gianfranco Mariotti wrote:
> [You don't often get email from gianfranco.mariotti94@gmail.com. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
> Fix three DMA buffer lifetime issues in mxs_i2c_xfer_msg() and
> mxs_i2c_dma_irq_callback():
>
> 1. On transfer timeout, i2c_put_dma_safe_msg_buf() freed dma_buf before
>    the timeout path unmapped sg_io or stopped the DMA channel, causing a
>    use-after-free during DMA teardown/unmap.
> 2. mxs_i2c_dma_irq_callback() called complete() before
>    mxs_i2c_dma_finish(), racing dma_unmap_sg() against
>    i2c_put_dma_safe_msg_buf() on SMP and risking a double unmap if the
>    callback raced with wait_for_completion_timeout().
> 3. i2c_put_dma_safe_msg_buf() was unconditionally passed xferred = true,
>    overwriting msg->buf on timeout or controller error.
>
> Leave only complete() in mxs_i2c_dma_irq_callback(), terminate the DMA
> channel with dmaengine_terminate_sync() on timeout, unmap sg_io in
> mxs_i2c_xfer_msg() before calling i2c_put_dma_safe_msg_buf(), and only
> sync back to msg->buf when the transfer succeeded.
>
> Fixes: 62885f59a261 ("MXS: Implement DMA support into mxs-i2c")
> Fixes: 5190417bdf72 ("i2c: mxs: ensure that DMA buffers are safe for DMA")
> Cc: stable@vger.kernel.org
> Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/i2c/busses/i2c-mxs.c | 9 +++++----
>  1 file changed, 5 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/i2c/busses/i2c-mxs.c b/drivers/i2c/busses/i2c-mxs.c
> index 0e634c23919b3..4bfd90e4383d2 100644
> --- a/drivers/i2c/busses/i2c-mxs.c
> +++ b/drivers/i2c/busses/i2c-mxs.c
> @@ -174,7 +174,6 @@ static void mxs_i2c_dma_irq_callback(void *param)
>         struct mxs_i2c_dev *i2c = param;
>
>         complete(&i2c->cmd_complete);
> -       mxs_i2c_dma_finish(i2c);
>  }
>
>  static int mxs_i2c_dma_setup_xfer(struct i2c_adapter *adap,
> @@ -609,11 +608,14 @@ static int mxs_i2c_xfer_msg(struct i2c_adapter *adap, struct i2c_msg *msg,
>
>                 time_left = wait_for_completion_timeout(&i2c->cmd_complete,
>                                                 msecs_to_jiffies(1000));
> -               i2c_put_dma_safe_msg_buf(dma_buf, msg, true);
>                 if (!time_left)
> -                       goto timeout;
> +                       dmaengine_terminate_sync(i2c->dmach);
>
> +               mxs_i2c_dma_finish(i2c);
>                 ret = i2c->cmd_err;
> +               i2c_put_dma_safe_msg_buf(dma_buf, msg, time_left && !ret);
> +               if (!time_left)
> +                       goto timeout;
>         }
>
>         if (ret == -ENXIO) {
> @@ -645,7 +647,6 @@ static int mxs_i2c_xfer_msg(struct i2c_adapter *adap, struct i2c_msg *msg,
>
>  timeout:
>         dev_dbg(i2c->dev, "Timeout!\n");
> -       mxs_i2c_dma_finish(i2c);
>         ret = mxs_i2c_reset(i2c);
>         if (ret)
>                 return ret;
> --
> 2.25.1
>
>
