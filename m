Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.59
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796409333;
	b=2m51ic6+HwrqJgwDwcXeBGpthr+B2oYRe24IUv3zP9ItsZg8LcI0ZeMS5SOlQtoXIcwh
	 9eIq7RiLhiKGmJN3ACVMGKpfw5YtvDAIiNgRNhJPctcnP9JcC76Lx2WzZMEZa5kMHPk1x
	 jsNayiHI9UEwQRWcpsXhqfHcBmAIrRhyV4wiYgf3uzzEK+nxwi5wrDGjw0hVNQJTUxkcm
	 DwYATIfhd3zl49O9ZfERF6K/DVj2C+VcmkrY+OAI9Ffgz/aHqTkwXJZohz0AfvZng0T6K
	 x4mnTMP9oLAftQOyunA+IWPCoZL2BmzPwgAyQiAFyp/jCLzEMuNAsX3j1Wyx7NNsj3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409333;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:Content-Type:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=oZYqz5NVqG9VtEyrf/ZId7rWl9VMbeGvnDXoAHZTSSU=;
	b=ETktWqJKOnkPNTI8/UleI7jmlRLoc4/OZfQV/stpUM/H7WnYtDDpyrrbSbUWNe41ACFg
	 NX3O5brDcQ+so1L8Quy/zJ7aEwM9DhdShx921dKf5S5kJdhYkq9ppSMHGxyYGHpktEWmd
	 GBYB8kxnVqVQh5s7LRjlqTwx/SMRe3k6PFk79nhZ6scA+VpqUI3jS2CmjprYw/FjCB/x2
	 j63mglJYw9kxH4Vuo9jpS/ZDHbg8GurKMYXmLCfA8B25vIWT6y9eYttvtpJGvkhA/kfCp
	 5ZXzfx93PpYrteVdZWzAe37Gsy3Jet/L3uJDMdohkDLiuS8LMkbtDJ7eOb5uXWc9jBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=EIUtQIXG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.59
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011059.outbound.protection.outlook.com [52.101.125.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AA4F606A322;
	Fri,  4 Dec 2026 18:35:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AA4F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=EIUtQIXG
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VHbHwrCaUycM6wuqWDAazWqykne6VOfaJMSDpsYew/vXJ85OW4rwajlGnVdu3tI3kqdVzA+8ZZ73PDXHuC80wK7f7dLNPKY37W0TDeZaQFLOMrP47v5PpJz5naFJDkXbFjOOYwm/4/RfhWjHTzb97ynM4+YPdQ3hIcDFuj1FIL6OQlQCWFDb5mbrquwAsSXyA2An936XNkhUjJfgPLn2pUBb+aH6Z+Y0OgRlgVGBfm21QGRkxgbsKmZTkNK+JcGR+BrwNrYrQjASbIHx0bMDzbt1QH3bqlgkg/sHDFoyXiqZ1vkoxeUAPw4wyKQchX1s8xnKduCvidsg+yZ9zF6tmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oZYqz5NVqG9VtEyrf/ZId7rWl9VMbeGvnDXoAHZTSSU=;
 b=k4TWKoGfqHyj7eOfm6lB5Y2pOr8bt846x02MyKWCQBG6mShP16ROO4tPHeVQ8t/bFcUY2kxrGXfNrawUk2WlVMx0wwUodgz7Vflm/6fJyPODLcVKWdy7W7+pWWPR5g2R1gF7HV7bz4LCHTI2Am7IusakzSv+wL+dHmqpvSCFgoz0l6erB6WZIlMkhbudcGvsfz9OhSWAT3JlfZWTYgH2PoABYoFCBEaNhWOxIVGnCW+qR1ai1P5VfXY5HsjD1c8FRvDObP/ccv4sS6mV0Mst5Vne7Q49WXEIq7AX0arxiJJIDkKvANuE7SZb6oyjY1+Qw4xGmNupXECQrLPuDjJX0w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oZYqz5NVqG9VtEyrf/ZId7rWl9VMbeGvnDXoAHZTSSU=;
 b=EIUtQIXGcsJ7fME08UCLv+ODnSzqXJnayjLBTw/vOm/UK3ezA81KP0/qeR8s6LTVY+o7tRbqBMLdOWubFICJwRgpdSClMeTZ04aD/NXvlhW9bJCmFSZhDXarH2XnyhIRYT0uGbex7ZYFQSYTi2LABl6tnj76SigzpfHspWh1Nx8=
Received: from OS7PR01CA0289.jpnprd01.prod.outlook.com (2603:1096:604:25a::12)
 by OS9PR01MB15493.jpnprd01.prod.outlook.com (2603:1096:604:3bf::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 18:35:28 +0000
Received: from OS1PEPF0000D210.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:25a:cafe::a0) by OS7PR01CA0289.outlook.office365.com
 (2603:1096:604:25a::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 18:35:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay004p.adwin.renesas.com; pr=E
Received: from ejcrelay004p.adwin.renesas.com (8.62.32.50) by
 OS1PEPF0000D210.mail.protection.outlook.com (10.167.240.39) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 4 Dec 2026 18:35:28 +0000
Received: from ramesh-linux-pc.adwin.renesas.com (deu-5cg1076prj.diasemi.com [10.24.1.38])
	by ejcrelay004p.adwin.renesas.com (Postfix) with ESMTP id AF79B300020C;
	Sat,  5 Dec 2026 03:35:25 +0900 (JST)
From: Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesas.com>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: chris.brandt@renesas.com,
	andi.shyti@kernel.org,
	wsa+renesas@sang-engineering.com,
	claudiu.beznea.uj@bp.renesas.com,
	prabhakar.mahadev-lad.rj@bp.renesas.com,
	andy@kernel.org,
	geert+renesas@glider.be,
	fabrizio.castro.jz@renesas.com,
	linux-renesas-soc@vger.kernel.org,
	linux-i2c@vger.kernel.org
Subject: Re: [PATCH 1/2] i2c: riic: Fix the bus busy poll timeout units
Date: Fri,  4 Dec 2026 18:35:24 +0000
Message-ID: <20261204183524.113058-1-ramesh.shanmugasundaram.vt@renesas.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <axL8kFBNxveW8Th9@ashevche-desk.local>
References: <20261204141129.65937-1-ramesh.shanmugasundaram.vt@renesas.com> <20261204141129.65937-2-ramesh.shanmugasundaram.vt@renesas.com> <axL8kFBNxveW8Th9@ashevche-desk.local>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS1PEPF0000D210:EE_|OS9PR01MB15493:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 979c1105-e5a3-483a-5633-08df52355ee4
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|4143699003|11063799006|22082099003|18002099003|10067099003|56012099006|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	LjkUC908p7vbt3zCNdUfxQABj9JOXckJsRyluaEuPTOgv7U7cezPybexRDrD4FgPlgBTwaclLqR93y+s5oylHQW92UI1iZSuJPdhZx8ft5Gi3ItcNn6tKKLIUH9a6CJ+veb1gKEXCIE9RLjE8wbFxXktalgcL6etK7RrwhZ2GA5clGDdW8cVzdpK+//CF9/xs2R8m/x4mG5+zM/jeLa74RgM6h5taV7OgM4dkPLupJ6r0luxqIuqkNsmN8IpEul9QC8fmJPUczVRO8hznEwn7s4YHSf27YJJLy9ujUTfjw3T9wA/DJ/cLdiGG5CPixjE/1AH2qEiF2J1ibZMMCxEvXAnwW4l0pcFZ3QzpvjmI4DxiJ0ISSWvGQ990J1jJe76BU4nSSSSSt4wmI86Ydnp4NDuSxA+peqiR1EhKVwpEtddS10rpR/fKBfD7LSsiXq2pdzmhF0bb3iMorKJldXvckZaFnprhTwl6O1Dgu2SXb8qDfEy64EMs7K5tuTBedgm0ZBRgwbFX7dRW8KMpls5Q7DUVh4kHM0hQrl9Jtm8xLdA9Sw8TQw1IGotDOfH8zTGE7YjfMoqVOxM070BJra/sd6Psd4IHwU9209sKS4MAdjsrEjAdKnnI1U7UG8RXQMNFHt66jTWqHZHAc9PEpHfoUgNFppi1EoyJYA02xVqyCKy91GrPNP3q5CVcyeBs1II6aMctioaRYnQGtuE8sZfwQ==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay004p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(4143699003)(11063799006)(22082099003)(18002099003)(10067099003)(56012099006)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	8ajYe8y8EE2sL/ENgoq3HwGiVYRmIufpAXsgb8iU0d34UvKWvga+s+61XSXB+H24BzNm2iH4NmZBew9Dt1ZdbAKOJRAaqePkO/wjMGnqrD+lFNnSNpBmrnucDdL8VqWVa0vE2hL8eFOe5lfX36ITU24VYpfkZR5bXPFGsrauezmtvPp/8aWS57sJP8x8WnMvfEKuiWCtO7hXSusulhoxjU9BGhUcnaNUWANgsOZ5CH+7vtfvX1orj43nv5eCEaLG4FRfsFFyUetFHw+QpSEDGIlP2jhLU/eDCLHfzzfwfeZYicOvALlFWXEIjXUM14gYmrC15mjKtrhxH4RYLg+vJnWR06RFUumbxXmUiI5Q73ODZwzG/dJwN1AfBI4oidaq5kdu3n+fZOyde9Qps2cyYLgVLkra2ALc2yjyQek9z2tINZ+9k/lU1CLkWtiauF7U
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 18:35:28.8023
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 979c1105-e5a3-483a-5633-08df52355ee4
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay004p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: OS1PEPF0000D210.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9PR01MB15493

Hi Andy,

Thanks for the review.

On Fri, Dec 04, 2026 at 07:46:56PM +0200, Andy Shevchenko wrote:
> On Fri, Dec 04, 2026 at 02:11:28PM +0000, Ramesh Shanmugasundaram wrote:

...

> >  	ret = readb_poll_timeout(riic->base + riic->info->regs[RIIC_ICCR2], val,
> > -				 !(val & ICCR2_BBSY), 10, riic->adapter.timeout);
> > +				 !(val & ICCR2_BBSY), 10,
> > +				 jiffies_to_usecs(riic->adapter.timeout));
>
> While at it, rewrap on logical boundaries
>
> 	ret = readb_poll_timeout(riic->base + riic->info->regs[RIIC_ICCR2],
> 				 val, !(val & ICCR2_BBSY),
> 				 10, jiffies_to_usecs(riic->adapter.timeout));

Sure, will do in v2.

Thanks,
Ramesh
