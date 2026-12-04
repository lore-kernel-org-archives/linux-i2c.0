Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.63
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796409337;
	b=V21TPoq+6mFaJNMGMLheBLca8zcHaxkCk67BBf8D2a+PRFhWYswpEm84XriYlsq8zlq8
	 qj7AgV8uipYLPqE9n4KoxZOp08eqGBX1IPQOg08NmQ4kJb9tzJl4WB5WU3+VV4lK0QLsY
	 W7uH14+vVH1Ss4MbiOHTOAOfs2o+tjeyRNJoFExBKmeRYOv4FipHZfeCdbBhyqY10E/r6
	 yaZdaCNpmaGwO/d0xeItrH0brwqsM9XX+9uq2Zwzq8HF3BgGWNfBJu9uVbIesP4G365Pc
	 sn/YWFxgYoBwx4E2SftZD3VZGMYq61YcQ3PwwwsWFvqaQGEQCbACTHtlA/QTk7Yj5nA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409337;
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
	bh=CwYx4yMT2YfGJLu2Oij4QZpQHlIKsO0lspd6FbAgw1Y=;
	b=q6sqIhDWRd2PxrANp3ZvZBizTGWuWW0qzEx5FtsyuUM0QO5VFTv2QLV6bsrGsSy/4v9V
	 ZusbuRki9AS0vAvXZn0Nujl1ESH/VeqNuOmPOfvOnJ2W/wiotF0wFJJOkzjHfTckqNaPK
	 W1cSvYj9KySty3CIjE8JioGtnrg+N0F++LXFjKMepGPkTYkKJzcw8NwgxrTSTElZLwNVN
	 5dQwxV3UcRdzRxhkj7CyzuUVdRv5lgoSwRWAXNFaYRhX1//1NMT3rhlLgJvggcdaLGULK
	 NaGEpdWjlFNKStivrkult2+ItQkl2wcMnsfq4qMW/A62zL+8JcP1gf4x1Wyw1QWDayQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=DYMp4Uvj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.63
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011063.outbound.protection.outlook.com [40.107.74.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7890606A32D;
	Fri,  4 Dec 2026 18:35:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7890606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=DYMp4Uvj
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yXPUsNvBG/7WWOqQ8a0qQD6vrhBoJKGlqjhYOEOF5MRHGCTmq341X6Qs6rY84SBU+Zs95uclR8oGJ5EqwDT3XbedHUgA5uCM7elkWg+ejFGqrvr8QlafxTZZNnvIlQq/aBpRgtnDZy5DixyKtd5WvWpuvfYstDTMDFU9uiootpUq7TfCalN5AotyFb4m7+jInu9Hv0jy+02IUTackvmaBKjHBSx6DUfXwiU0dHZuCi4/BNfeek6cYhxm9B7W8OdpfF6tnH00KYfFymIJSJSeIqB1YU0XX52wxxYicVQfkwHYWcPT+BpaldDyA0VKXwnB74BCKoWePPAstsBCrCiEfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CwYx4yMT2YfGJLu2Oij4QZpQHlIKsO0lspd6FbAgw1Y=;
 b=dq2mK7DlJ8vO3LyV6fRkW1CUf42NaZV830p39RgLn173GbhsO9dRZcMS5QpG5kaWODrDBoOa59fuMBkfEPV76p8lSfhUrQLPF1aQZqlTB0Evza0hI1IEeUuXoENTdP0zkssDNkjYWtDjSlYoPuG1SAHtsj+GFNmVYKNCZTRbmjW5MJ6/Jw/XPb+d8lamML95Ey6zUXvxToQkEHUWqE80uAj4ZAUSLpSubYbq+0zuLxnkCz3lsUM8T73I+CS1MUsFUG1wnkTE9w1+jrJ55W4IxER3EFoTAaj7DasSfu6/fTVLQSm12QKCkU69u+iV/FEu4H+WuqSUhhmhoAldiHH81A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CwYx4yMT2YfGJLu2Oij4QZpQHlIKsO0lspd6FbAgw1Y=;
 b=DYMp4Uvj3TBi5QdTU63MFOW4JGJ+uHN1Wgs8PtT5mYSxml0zwm5mnIu/aPmZgJgOh+aJYAxNuR7QFEoVZAAjDG4LzxbichmNqa7um4r+dpXouluad+Rx6ZTg24e7gmr8B09woxw8R1GnIIU/wF4v/yA3HNSNLGxnDycEv0EIik4=
Received: from TY4PR01CA0069.jpnprd01.prod.outlook.com (2603:1096:405:370::12)
 by OSCPR01MB15449.jpnprd01.prod.outlook.com (2603:1096:604:3b6::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 18:35:33 +0000
Received: from TYO1EPF00005022.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:370:cafe::76) by TY4PR01CA0069.outlook.office365.com
 (2603:1096:405:370::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 18:35:33 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay004p.adwin.renesas.com; pr=E
Received: from ejcrelay004p.adwin.renesas.com (8.62.32.50) by
 TYO1EPF00005022.mail.protection.outlook.com (10.167.240.7) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 4 Dec 2026 18:35:33 +0000
Received: from ramesh-linux-pc.adwin.renesas.com (deu-5cg3232nng.diasemi.com [10.24.1.38])
	by ejcrelay004p.adwin.renesas.com (Postfix) with ESMTP id 3D0553000226;
	Sat,  5 Dec 2026 03:35:30 +0900 (JST)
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
Subject: Re: [PATCH 2/2] i2c: riic: Wait for bus free after bus recovery
Date: Fri,  4 Dec 2026 18:35:29 +0000
Message-ID: <20261204183529.113092-1-ramesh.shanmugasundaram.vt@renesas.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <axL9ASkPGAL0OmV0@ashevche-desk.local>
References: <20261204141129.65937-1-ramesh.shanmugasundaram.vt@renesas.com> <20261204141129.65937-3-ramesh.shanmugasundaram.vt@renesas.com> <axL9ASkPGAL0OmV0@ashevche-desk.local>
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
X-MS-TrafficTypeDiagnostic: TYO1EPF00005022:EE_|OSCPR01MB15449:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 0cacc4ef-2789-4650-9322-08df52356189
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|376014|23010399003|82310400026|22082099003|18002099003|56012099006|261026121527099003|10067099003|261009223027099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	IHstAycjMqh8XwaoN/rC62g4x28HFJMM/DRW3niaXg0f1muHpYyEcN6LIsX9+Rc4gaYfwKKuLSof0piYzm9E72jOrpJ5J3WZtunr4gE6tQMQzZ4z21gII9tzIHZy9UluSlL1SmbaQD2JBFQySEYfLyea2bpYb7ZFfpF/a3yziQjoiJc3HhcLRB3huskEnkm3RO4b/6laB+KSDSToJxPTOlSDV7q80KCv2WLAcniK5Wn+myhDPPQJJUbl7NRaFogS3i/hsnYK6/rV+KxREeSvz76iTMl4aDSvV9E/cg3Iv2EDarvyWlqneDJN6b62falemVgfgAfiX8jS3Xm6YWx3Fpv1Z4+Boao3uVYPRFm0xTAUImUHCiNOqRJz1VbKdzEq4JAmiCmxmhtmLiN67762KEU+2Zn+zI+odc/8ecoTqn8JjxFa9rW7/BozY8CVatG7qM+IFcsTHxS+IGw1MWSZJZBlAdc61t0JUF8qskIFg6wKVd+UWW++eprgaG0ddUyx6dkfDT25JpTYFSc4uG232serXJXMP3TMEcf5DXpGWEjAtIK4TaFSSvBU8Ekm0FYWC/dnKdoumVV9vYQjvoGRG7R3gWolfVQ3YZlfcg6o3csiRKa+YH8ZhV6XdAPzw+Xsqat6hpVH17Em4B/aj01yNRB/96/TrI+uUg4hGEn8JfpAr69BpLTsWst9w/Ae/b7WxGO+lJqcNFoNbiBjaVwnww==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay004p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(376014)(23010399003)(82310400026)(22082099003)(18002099003)(56012099006)(261026121527099003)(10067099003)(261009223027099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	2OaYndGFHtfm5O/J/hOvVl48y6okIuDzNFauf/yBhUy2bSkpdTx19Qxq5vRCcI/7o+34j7BJIwvG8ydmZDqscDCGUN7Zpga4/BxRt+VbzeizfflTjUj7hNpdAFPgGEHCn2qzmnxMU4hc85DxKjNvhFc5WUV2EKgIn+4wzaUwLdSl+9ro1s069Tx4UuhYrjXn4HV5vEHf0CseQ4Ua/thNVWKMKogp8WKkazQQqCCoWAUI1gtUsK7UGOGJCpAj7GsA3SNRwJTj9H0ZQ0DQ4+kD5LowP9/5B7RrPx4XA0MaCCPp4hL0ELMBEbzF6C2eLdf+nA5CcYmFOJFvPpBbJAO7QcAbfGyN8uANRM+lqduj62UX7a3wpmjdkgPvWKG2qDMjkgUnGEwKxhOfyOO96tEmwh0t1Ct/BnfpgfymnIKrhJ1MHT4VxetpyhcIQsILCcrk
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 18:35:33.2543
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0cacc4ef-2789-4650-9322-08df52356189
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay004p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TYO1EPF00005022.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSCPR01MB15449

Hi Andy,

On Fri, Dec 04, 2026 at 07:48:49PM +0200, Andy Shevchenko wrote:
> On Fri, Dec 04, 2026 at 02:11:29PM +0000, Ramesh Shanmugasundaram wrote:

...

> > +	if (readb_poll_timeout(riic->base + riic->info->regs[RIIC_ICCR2], val,
> > +			       !(val & ICCR2_BBSY), 10,
> > +			       jiffies_to_usecs(riic->adapter.timeout)))
> > +		return -EBUSY;
>
> Why the original error code is shadowed?

Thanks for taking a look. I used -EBUSY because if the post-recovery
poll expires, the controller still reports the bus busy and the
transfer hasn't started. That seemed to fit the bus-busy case in
Documentation/i2c/fault-codes.rst. I'm happy to pass through
-ETIMEDOUT in v2 if you think that's clearer.

> Same comment as per patch 1 applies here as well.

Will do in v2.

Thanks,
Ramesh
