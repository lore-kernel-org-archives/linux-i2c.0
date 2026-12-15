Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797351423;
	b=dfcbzpOr0XEqFaZ3/j/5C0CO8hIZ5dHa6qiIfUC+DVgIuvR6MK6fvlRPJ5XsKmDeitmi
	 z6NgwmM3M4ct/cQ98WAOTi9ByNrEabOoBlqDPDMCVMiiaqdbknlCnO9uDn/9FxW/N5nIV
	 nicL9Bwp/UiOFjBujlP/zvXrHiGi/HJiV5lXY8tfkorQTIIo8LlRu6IXLT+N8rp4RcbLX
	 LgZiXaXphOwITdwKY0cpfWXeK9zIf8AJRTibhAEYbGMmL4k+LzzBxKPlF7pulBllL8OgS
	 VOnetDIcXhsJZldoahkpMNh62E0m8kO39BkP2mKyUfTWxDHynVnKG/JYdAp7Jf5zi5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351423;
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
	bh=isfA5tke+jmytdnlWjYBP2OvV/XlPPzQ8aCYN86++j8=;
	b=hpE3y3DoeNG/Qu8hlXU7U2p0KgSVrb9E9t5kQ/jquzg+onQo1/SNrcD1Byo+/EAtEnw6
	 V5JfVBYov/GgC2o7Vemusx2VlSij6E9HzNl1dxvH2KyYqLGdBuvBRGOK1V0Thyquhohxi
	 m/x9KXxXk8u2I3EQH3xiJpHrbeWIWvnusDoU4duqXbfnIwFQxZHSC58FrlvfUFlmVRoCP
	 MZPdWVeffE1o5a7sqyn6M/otYGHsZmWQCd0nGsSx780PJFOxazOQMCtUdf+jskbuXruWH
	 egHmBPnUcaTOiAdzCnnbPplWeI4VT6hNkKiyTpiLmk3Q0M6yNBw9Pdu+fAzlJPAnWEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=SyYSIsK3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.42
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013042.outbound.protection.outlook.com [40.107.159.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D386606A31D;
	Tue, 15 Dec 2026 16:17:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D386606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=SyYSIsK3
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IFsjg6LW+zb23oScXgZnv4GkCXv+SDs5EENt4LIyqkeAv9paGVuKj4Wt3/oulgnj+jGayEdLK4jIIG8iiI9za4OedcO1sX+T0FZbJYBpH9PTlc8TJ0/sWt1Qii4uwEl/S8xsYzidlB4BQA/RJGG23hBm5LDq8jkL486CmEkvMGtYvqErMaSUKE5IzEQZeuoaXz/AZDKFb5MbXZ8wZ8cQIxpoxk9gZSuWKG+A+RmOnUerinA077WUZv8uYteHONTPqoaqXfUeN2ymNbAmY4Ljy3zBtI8TdQKXT4GEogkNSKFEclpHas/EJ+9Yh9Ct69cAODiPthk4NmKPHOd0MM14Bg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=isfA5tke+jmytdnlWjYBP2OvV/XlPPzQ8aCYN86++j8=;
 b=hJjRJkRKFP0hspUXZjP7CcewjJehCwKKdz6wvEYtg0aQbXY5k1Yqk6xZ+xziEHBMZuSJIkp/7YNUEbpKkHjO4bOioz3j+eI5UVXzc1tur705y2EtkNEtDwMI/vMuRbSN8omqNAxU59AfCXZVbpU8TlXMN/MYBBVzxgvniGuR2UFJdPDmHuIRJwI34g5v3/s4jW2nh3pERmnECZvHJr4Gie2S0kslQLkWM2oo4XqevRUAjCr/+tdnrw+JzADVAu1lkJmOyzaiGVgnoIgZAuAwu7RmvPKFvDgs45/JJ0UUPhgYvI1nx/hiXfWAyMMqGFqa9I46yCAE2fQ0x+3/ZY93Rg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=isfA5tke+jmytdnlWjYBP2OvV/XlPPzQ8aCYN86++j8=;
 b=SyYSIsK3ST2Xe5wzoAxkIu8ejbodmD/h8j+2rXTGPsfgN8jxk1ScoU2FFF1WEtYlvhKGWr++J6reDluba6f4XRMbJb1XS6jZ7gv+QRn7l1ql7O3ndJAQFQT6V6+/T2NUCkmmkCCv06/zMddvK3woAUuX/+syugevsK0jlHUOFccJU23P9fRxoFELYHLF5VzAcqimuGo+ZMqGJgEnlQ9hEeAFiT+YHCjhhVZlHFyhcTQ9ANFDmvZio5IOhju0OIfxvBDs2ktMoSMbIARhI94eB+Hos5VfwW2x02GTKtc9bv6Zy4ctUUVhiQ5v2oTwc7euuxuTJCZXSQbrwb0VsFF6nQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI0PR04MB11818.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 16:16:58 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 16:16:58 +0000
Date: Tue, 15 Dec 2026 11:16:50 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Aniket Randive <aniket.randive@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>,
	Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	naresh.maramaina@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
	dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-i2c@vger.kernel.org
Subject: Re: [PATCH v4 1/3] dmaengine: qcom: gpi: Add I2C bus recovery opcode
 support
Message-ID: <ayFn8irBksomlb91@lizhi-Precision-Tower-5810>
References: <20261103-20260826_aniket_randive_oss_qualcomm_com-v4-0-59b3ce96dc4b@oss.qualcomm.com>
 <20261103-20260826_aniket_randive_oss_qualcomm_com-v4-1-59b3ce96dc4b@oss.qualcomm.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261103-20260826_aniket_randive_oss_qualcomm_com-v4-1-59b3ce96dc4b@oss.qualcomm.com>
X-ClientProxiedBy: BY3PR05CA0011.namprd05.prod.outlook.com
 (2603:10b6:a03:254::16) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI0PR04MB11818:EE_
X-MS-PublicTrafficType: Email
client-request-id: f919c578-bcae-40c5-b099-fe971b63d767
request-id: 9c1c613d-a6a5-483d-c359-08df5ac6d82b
X-MS-Office365-Filtering-Correlation-Id: 9c1c613d-a6a5-483d-c359-08df5ac6d82b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|7416014|19092799006|261009223327099003|22082099003|18002099003|261021130227099003|261022115727099003|261021123027099003|261021135927099003|10067099003|261026130827099003|261026140227099003|261028144727099003|261102123227099003|261021121427099003|261022105027099003|261022075727099003|261022113327099003|261026121527099003|261009221727099003|261009221227099003|261009220027099003|6133799003|261009223027099003|4143699003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	0Sfvud5h8EKMulsSsPvfyJTOviFKgHxU55tSRcJsT8MoNtcQFJQjgNcMoSwfxYPYNY3OVV9OkQ6nYDvNmBob3gpsQVY7BL7whRs4KCIdT2NF+GXIHv2nBbzRlkz7cCXaF6eH+6HgHldl5eaTLhZDr+oV+jEDbUPqf2a66YeGUjqUfxfPEl4Il+b6KvmWeaLpTsiJIapxDVfVh8GYQF5mMKwz9k7DPnsr6kNlqayol0EV1K14kDg2Rm5e5Q+pIROmoUy/LDJJLMGzbUZXKmsWl8BxXMBoDdUi0yx3FxUCxy0O5mnO3OHgSp7Mmc3QbKoASOANQW1Z1nE0UQq8h5AvJHK+g/Qdkr78AJ+mu7V8VU4PNWr6BXLw+kvn6C04vg9HyoyLcPHj2iy1mQRDD3RIjlh3C1jNcl7uaRQVrYQyOfawanNvtPaMlT9jsgh3CQVTKNHC90XNMgVxrK+UogUhc/Udo8aZ06NQGdnY7nWot4XMAH8lU1zlLCA/2YzRB7Tlbi0GmJy+sHems/qxz7e7FLKzt8VROrWBGjxhmXlgqj1GEqEESrWguPDEiFnHXRgM0y2zZpik5ZuCBhzIhrMLoFyIQAPcZR28xiasYVtO8WC7a2XVsTwmYyBF2Ei2bIq09eKzJUI2CgwOpwXMzrNetCfyb7Fnlq+FnqLhHo7OddA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(7416014)(19092799006)(261009223327099003)(22082099003)(18002099003)(261021130227099003)(261022115727099003)(261021123027099003)(261021135927099003)(10067099003)(261026130827099003)(261026140227099003)(261028144727099003)(261102123227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261022113327099003)(261026121527099003)(261009221727099003)(261009221227099003)(261009220027099003)(6133799003)(261009223027099003)(4143699003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?E0CMPxjsLgfNGFIaVLdlCWFj+MpNxIdm6WvjbwqbiRPU2ZWWn+aSNYPzJBld?=
 =?us-ascii?Q?a7tAXhKvm1wr0Y2Ul3we+efGySEfXloQs/JR51FI8S8GTpuDAlYqS1WKsNNM?=
 =?us-ascii?Q?kWMzYLxGQzBRzuzFm3pNhFOq6B9cGw/AfjLi7QG7BcPdpVhCxZ1bVPeVW3rG?=
 =?us-ascii?Q?2XYBNYLdBtGTh8QPSADhihQyBwAVFDEb9KfeeOTxyqMUTmFCgo8LORP0PH+t?=
 =?us-ascii?Q?oHSIk42TLzaVAqeZFlMsHUGYWMGGI3D4fhaKHCUnL+dZMgtJWtJsA/tro6ph?=
 =?us-ascii?Q?y2grPI6e1QdcyGqnxitBZIZPcNwM9XZ38ILldsD32bMeNEGHF3ysH86hIJZL?=
 =?us-ascii?Q?ssDXQjqspb+bRamVPnngJCtLSGT7dOZxZJMyUemEedE1ydZcSfUtnSOe19nz?=
 =?us-ascii?Q?7hFF9dUwoE+KtPe25DraAtN+/Vx4FNGZODFrcttTgdQjuXdHFeX9kSk+P3l2?=
 =?us-ascii?Q?GvbyOjGxYFAGJFQcCVCSdJthkioAstaXFnNxV9JIIsG+DyF41Ltfk+ShIrjc?=
 =?us-ascii?Q?enCxskCC7kHqZXYjypK8xt3zijihWJvVdDc7ILigMt6EYtTpngIEAQeetsmu?=
 =?us-ascii?Q?fqaGGcXPIVEKrb0SBAPi6zrVTh14CpgzYxQAWAt2HozUPDLe/LK+Qrja0XPw?=
 =?us-ascii?Q?DmI6xGHOagEipuE7qnRGoYztKrfeWdAKOinhTuRSX4qyTFzMdPhVSB8J/gFk?=
 =?us-ascii?Q?Xvx1vetK3z5eZNkhBC7czgB0cwwXtSPN1UIV9Pw8NTb8d+a7dhFHABr9JBoQ?=
 =?us-ascii?Q?x1cwMg1OO2/tBeUEJG+ZNCiJxFsRs67tN5gyQf08RnKDjrMyuKU427BdeIQP?=
 =?us-ascii?Q?AZc9qyzTV7ZdaOOBkXU9iCpl9PLPt5Ux/Sz3R1nwVE/6W/iYaYgC2nO0Ilyc?=
 =?us-ascii?Q?1VUe9yEWoOlwUxJw7GMwq/IhpDpgwDerWSoisWq5zEx52t4MaRDHw1jqh3w0?=
 =?us-ascii?Q?KwtYyRfup4CWVgADvvzYpxTPOTkM6s8Q8W/pWHKhWFD7B5GCMbhYQRqlQMiF?=
 =?us-ascii?Q?KvtIVrV6bQ9oY+7HKP+xSirFVlTAtfeNgDM/WzSw6tBdWxSJZAuqVuSKfA65?=
 =?us-ascii?Q?FKD4RuIj9YIsbhwOlT1zBlbaCVyb9ovKAAd4shxKkoU7C8TP51nG0SxNkS9o?=
 =?us-ascii?Q?NN2uY/XtVGlJEYcoaIIJc6WHGJJv0TTH1kEYgs64c33PwsmUCyEPYEwpF8IX?=
 =?us-ascii?Q?LNDySqlZTTDfjVSlffTj0x6ZnhbUSCMGHb93GkQciKD3uCFc0RUI6W5TfHDY?=
 =?us-ascii?Q?VYLhHJr2gpodP/IuBqTgNQ35cAEMlSqjtcYJb9OADf9nLgbN9l5RiSpFWhYC?=
 =?us-ascii?Q?bUhNYFectU2y7IVXkcPcjx3TNUoa/UcrG9SUhaP+svKTu6EA15W4kFrQAxHT?=
 =?us-ascii?Q?pSrNaq+OjO/ayRCZBUsCSlXY9bWP1Bs8R3KRhwD2NL+mbtjomqbNvdkmeKb8?=
 =?us-ascii?Q?8W6O0ALoVEc5qtaZu/PSUCdfAKMXuVLNIrU3I00ddOeWOR/JkrAmKCaurgQi?=
 =?us-ascii?Q?5xVymMM3bSYroAqgGNZmu5rNUZ5RX2HuLRYcK0VI1b0pIHvWlw7R8Kug4CJi?=
 =?us-ascii?Q?vur7DwS9tuJktvtxYqVz02yXaFGoPHcZmIpsX+G3iSdHsPiPV4Mooq9WyUNz?=
 =?us-ascii?Q?f4fnLz8AwZc0u0nSvRL2FrV17WyTtMwSyK0ycJwIE3vQdFc/cyyLeea4VI1I?=
 =?us-ascii?Q?JIDNTGkJZCatRH1O0zjJw9UC95LwW7EnpM0tNAL0mH0HiDCcnLikZJsNxiJW?=
 =?us-ascii?Q?kZ0rV57Ztcr4rOQ/lQx0m3QlJrgRE2GN9aY5RmmTD/3/tr7IkE/s?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9c1c613d-a6a5-483d-c359-08df5ac6d82b
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 16:16:58.7408
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zR5f9NVy6wA6qglma93gf1oC9XGBU81949UXhaEC5XzdfxgS8ITTI8lxdDJj97zH97jru9CxJ2/cuSw+eoz+cxluha3g3DlGYpWlmiFK1+sW2M0U6UNbUgAajla0e602
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB11818

On Tue, Nov 03, 2026 at 02:26:40PM +0530, Aniket Randive wrote:
> The I2C_BUS_CLEAR and I2C_STOP_ON_BUS GENI sequencer opcodes release a
> stuck I2C bus, but the GPI DMA driver has no way to emit these
> zero-payload control commands, so an I2C controller using GPI DMA
> cannot recover the bus.
>
> Add I2C_BUS_CLEAR and I2C_STOP_ON_BUS to enum i2c_op so I2C drivers can
> request them through gpi_i2c_config.op. Handle them in
> gpi_create_i2c_tre() by emitting a CONFIG TRE (when set_config is set)
> followed by a GO TRE with IEOT set and no DMA TRE, and reserve the
> matching number of ring entries in gpi_prep_slave_sg().
>
> Signed-off-by: Aniket Randive <aniket.randive@oss.qualcomm.com>
> ---
>  drivers/dma/qcom/gpi.c             | 30 ++++++++++++++++++++++++++++++
>  drivers/i2c/busses/i2c-qcom-geni.c |  2 --
>  include/linux/dma/qcom-gpi-dma.h   |  2 ++
>  3 files changed, 32 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/dma/qcom/gpi.c b/drivers/dma/qcom/gpi.c
> index c41bfac65ddf..3dda58e6a99d 100644
> --- a/drivers/dma/qcom/gpi.c
> +++ b/drivers/dma/qcom/gpi.c
> @@ -1620,6 +1620,17 @@ gpi_peripheral_config(struct dma_chan *chan, struct dma_slave_config *config)
>  	return 0;
>  }
>
> +static void gpi_create_i2c_go_recovery_tre(struct gpi_i2c_config *i2c,
> +					   struct gpi_tre *tre)
> +{
> +	tre->dword[0] = u32_encode_bits(i2c->op, TRE_I2C_GO_CMD);
> +	tre->dword[1] = 0;
> +	tre->dword[2] = 0;
> +
> +	tre->dword[3] = u32_encode_bits(TRE_TYPE_GO, TRE_FLAGS_TYPE);
> +	tre->dword[3] |= u32_encode_bits(1, TRE_FLAGS_IEOT);
> +}
> +

You should decouple dma-engine's consumer and providers. DMA engine should
not care about these periphial specific controller words.

These logic should be in i2c drivers, by use standard dma-engine APIs to
pass whole dwords to dma engine providers.

Now support new callback device_prep_config_sg, you pass these information
by slave config.

Or use new APIs to get special descriptor, or apppend addtional information
to dma_async_tx_descriptor, such as reuse metadata as dwords[].

at least two user (+mxs-dma) have similar requiremment.

Frank

>  static int gpi_create_i2c_tre(struct gchan *chan, struct gpi_desc *desc,
>  			      struct scatterlist *sgl, enum dma_transfer_direction direction,
>  			      unsigned long flags)
> @@ -1650,6 +1661,12 @@ static int gpi_create_i2c_tre(struct gchan *chan, struct gpi_desc *desc,
>  		tre->dword[3] |= u32_encode_bits(1, TRE_FLAGS_CHAIN);
>  	}
>
> +	if (i2c->op == I2C_BUS_CLEAR || i2c->op == I2C_STOP_ON_BUS) {
> +		gpi_create_i2c_go_recovery_tre(i2c, &desc->tre[tre_idx]);
> +		tre_idx++;
> +		goto log_tre;
> +	}
> +
>  	/* create the GO tre for Tx */
>  	if (i2c->op == I2C_WRITE) {
>  		tre = &desc->tre[tre_idx];
> @@ -1692,6 +1709,7 @@ static int gpi_create_i2c_tre(struct gchan *chan, struct gpi_desc *desc,
>  			tre->dword[3] |= u32_encode_bits(1, TRE_FLAGS_BEI);
>  	}
>
> +log_tre:
>  	for (i = 0; i < tre_idx; i++)
>  		dev_dbg(dev, "TRE:%d %x:%x:%x:%x\n", i, desc->tre[i].dword[0],
>  			desc->tre[i].dword[1], desc->tre[i].dword[2], desc->tre[i].dword[3]);
> @@ -1825,6 +1843,18 @@ gpi_prep_slave_sg(struct dma_chan *chan, struct scatterlist *sgl,
>  		nr_tre = 2;
>  	if (direction == DMA_DEV_TO_MEM) /* rx */
>  		nr_tre = 1;
> +	/*
> +	 * Recovery opcodes do not require DMA data TREs, only CONFIG
> +	 * (for set_config) and GO TREs. Since gpi_prep_slave_sg() is
> +	 * common to all protocols, verify the channel is I2C before
> +	 * accessing the configuration data.
> +	 */
> +	if (gchan->protocol == QCOM_GPI_I2C) {
> +		struct gpi_i2c_config *i2c = gchan->config;
> +
> +		if (i2c->op == I2C_BUS_CLEAR || i2c->op == I2C_STOP_ON_BUS)
> +			nr_tre = set_config ? 2 : 1;
> +	}
>
>  	/* calculate # of elements required & available */
>  	nr = gpi_ring_num_elements_avail(ch_ring);
> diff --git a/drivers/i2c/busses/i2c-qcom-geni.c b/drivers/i2c/busses/i2c-qcom-geni.c
> index 5cc47b670bd1..60b6273f538c 100644
> --- a/drivers/i2c/busses/i2c-qcom-geni.c
> +++ b/drivers/i2c/busses/i2c-qcom-geni.c
> @@ -34,8 +34,6 @@
>  #define I2C_READ		0x2
>  #define I2C_WRITE_READ		0x3
>  #define I2C_ADDR_ONLY		0x4
> -#define I2C_BUS_CLEAR		0x6
> -#define I2C_STOP_ON_BUS		0x7
>  /* M_CMD params for I2C */
>  #define PRE_CMD_DELAY		BIT(0)
>  #define TIMESTAMP_BEFORE	BIT(1)
> diff --git a/include/linux/dma/qcom-gpi-dma.h b/include/linux/dma/qcom-gpi-dma.h
> index 332be28427e4..b9b75c302825 100644
> --- a/include/linux/dma/qcom-gpi-dma.h
> +++ b/include/linux/dma/qcom-gpi-dma.h
> @@ -52,6 +52,8 @@ struct gpi_spi_config {
>  enum i2c_op {
>  	I2C_WRITE = 1,
>  	I2C_READ,
> +	I2C_BUS_CLEAR = 6,
> +	I2C_STOP_ON_BUS,
>  };
>
>  /**
>
> --
> 2.34.1
>
