Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797436761;
	b=Uom/5YL2y/0Ckbbhqp5tbjtO4Z5rVdf1EdaP6xD6/RmrzGNWS7L0Bd537EPUyDArMsNq
	 lwJkDR6Md9NAMMJi6kZFE3/Gn/u8eFYvMx/QLegVtqGRkaXdXw1bEQUIP9raLaGVX+dTY
	 +II1ces1F6SCwA6fflxrYE72pz11xSH4bOi+PhwEU6cj/dVAiOt6RTrMAJpZVTJsHSlbP
	 F2He3BmZo0YTZWCRgz+wdZ/U+A2KTstzdDBMt3TwPrHXBOaK7VG04FaTTgQYch0ab6fLI
	 S9XGUgkKEZIDnk/mWlH/jvdVXnEfo6eMwvP0818ZOB66VJHUMa9aydl+Okh5XAQPsPw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436761;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=XL4JP0r4FGjO0+K28S/HIty/GF9T8GbZHG399UBOCUY=;
	b=ZkJ+lZ3y5nWW5iZdDWw3wIsq4hiMW4TWzVB1k1fBqQV8rWk59eaa4B60RCAMt0sZ2lN/
	 UekEl1qWbkwIW4z4+S5qL9Ko238JGIc02BfMQOnuqWlqvGVey+n3SZgPERWzxUxWMDO/8
	 rWzHSPxVz0Li03OCOg+721MNQ18oo5TsnoKMevVVLFXPY0TLFZA5VL97yICrgbBGjvieM
	 cANG8fZ6Cz+d8ANUHm1ED1vj+Qem4R62jHsaH9E2bs873zAAgchLDgpnzj8smPWfIUezi
	 z2vj+142fbcSdiqFnX27HMg0V+xwGi+JPo60bg1LbRnIfhCahFS07W1gIiMjd3DiEdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b="ZP9/evVW";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.5
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazolkn19010005.outbound.protection.outlook.com [52.103.32.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6535C606A321;
	Wed, 16 Dec 2026 15:59:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6535C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=ZP9/evVW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DaOomkKESRJpMAQY51ymgWjq3/wenBCpnxtiiL2LGbmfWviFWVB71vXUm7yytKzfCnEfexY9jUx1zV5YHpiHSiYKeI9ihgHHZwnqTfh7bHRob4weRqyZaCH7yUWK72mFvDNuRutSrnpa5wTh303hIqFmZ/wDa8JsrCCavshluXttBdZg7YmUI549K7apEFwVPtGXYnoxhbvH8wWsedyo/YkkM1sC5nkcVhcKDesyhPVbmfH5YTJJ0xMlHKz4UF0PmwkwMGRrEZEyRIni4I9l1c5sRuFEvmrDIvb2yKuFCkSo7+iTPayNhFJ1QoYO/celaIPK7A1QTbIycntYt0AhEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XL4JP0r4FGjO0+K28S/HIty/GF9T8GbZHG399UBOCUY=;
 b=oB5vGbSgYsr27pUWYQfDCk4lhXPTjKUpQKq7bP6NhMJ3U+KgLQ26LedsTezauhHa/eBIg6mKM+pIw0w4RQAuyRC4qLP1xVt9vHr0dG12KzayJfB5mf6fhgUocvhS8gT77Dnujv3lPJmfqey6ru05athSJRZPKV09s00WE6gqmwTf0fxuPv1FUqf6VLxztmbX5D0KnreMCeW+CK3wqyigEhvqcbYLovF9hpprodtyd96EjF0b2aM4Ukg2O04SBZTPdvOaWg9v5RyTb6avGh90YV6DrbcwnQNTDnChW67oHyLYVwQwVIK6EGsv53ysr01eJpW5gdsBOqCkiOawkDuIqw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XL4JP0r4FGjO0+K28S/HIty/GF9T8GbZHG399UBOCUY=;
 b=ZP9/evVW5Zhv7rrLUL12IfIF85RGEhMI1U/AvVM+lEjqFNX9LN/GC/ZJT6sblL4+1EQnzv1BNvnlq2+zHl1cOCIzdIYqHdBqcGUI43CSUyq9M8QEyE53CFXFWskNESyg7p8j7PzkDZYMCcuLhDtycjPjozpVFxGuXgUTsf7Za78EaGIGdqUG8f9ezFKJfh2SOyZgVDztNqEnuivWv2GgGImVQZJm4Mrlibx9fmXIGA7YQDkoX6qf0Oo/QM67OD5jiZHEeoLQVmhWFMXuvCHAc2Wde7xffAMF0APjiBgizvbit9KLz43iGpxwRS/ZuZVPK15UsL+LZ+DHidCT9hiRWA==
Received: from PA1P192MB3260.EURP192.PROD.OUTLOOK.COM (2603:10a6:102:503::7)
 by DBAP192MB0889.EURP192.PROD.OUTLOOK.COM with HTTP via P2P; Wed, 16 Dec 2026
 15:59:18 +0000
Received: from PA1P192MB3260.EURP192.PROD.OUTLOOK.COM
 ([fe80::4cd9:8fb1:a060:f39e]) by PA1P192MB3260.EURP192.PROD.OUTLOOK.COM
 ([fe80::4cd9:8fb1:a060:f39e%6]) with mapi id 15.21.0688.013; Wed, 16 Dec 2026
 15:59:18 +0000
From: Kennedy Cheskaki <kkituyi@hotmail.com>
To: Andi Shyti <andi.shyti@kernel.org>, Hans de Goede <johannes.goede@oss.qualcomm.com>
Cc: platform-driver-x86@vger.kernel.org, linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org, Kennedy Cheskaki <kkituyi@hotmail.com>
Subject: Re: [PATCH 1/6] i2c: cht-wc: Add Athesi RT80 charger support
Date: Wed, 16 Dec 2026 18:59:01 +0300
Message-ID:
 <PA1P192MB326082CED42525A406C91532B75E2@PA1P192MB3260.EURP192.PROD.OUTLOOK.COM>
In-Reply-To: <56920106-65b8-445f-b94b-90fa906442ba@oss.qualcomm.com>
References: <PA1P192MB32603328C956769A3F243DB8B74E2@PA1P192MB3260.EURP192.PROD.OUTLOOK.COM> <axsdWBTF57fA8VTU@zenone.zhora.eu> <56920106-65b8-445f-b94b-90fa906442ba@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: JN3P275CA0029.ZAFP275.PROD.OUTLOOK.COM (2603:1086:0:71::9)
 To PA1P192MB3260.EURP192.PROD.OUTLOOK.COM (2603:10a6:102:503::7)
X-Microsoft-Original-Message-ID:
 <179743674177.36388.17784568293897037333@hotmail.com>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: PA1P192MB3260:EE_|DBAP192MB0889:EE_
X-MS-PublicTrafficType: Email
client-request-id: 4292cd97-0cd6-4a51-8083-996b5146594f
request-id: 005c2a93-a250-4d3b-8536-08df5b8d8a35
X-MS-Office365-Filtering-Correlation-Id: 005c2a93-a250-4d3b-8536-08df5b8d8a35
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|15080799012|24021099003|23021999003|6090799003|5072599009|25031999004|19110799012|8060799015|51005399006|25010399006|3412199025|440099028|40105399003|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?RllvZXlNSVFrTndIbDN0WjVNdGlHN09iUTNpeWxoL1NiV2RBeUhaMXF6Nzgz?=
 =?utf-8?B?WEoyNkpVL1hZcjQyQVlEQ2YxRVVRNE03K0xDMzlaVHRUVWgvbUsvOEdoL205?=
 =?utf-8?B?NEVjcmRxZC9RZzJTdFVoMEpGN2dOb3RRMHc1OTk2QnREa3ljbi9YOG5HRTJZ?=
 =?utf-8?B?VnUvaWQ3L2pablFDaXBJREVzNTNqeHo5S1VGdnZ6VFNGejhOc29tRFNXWnVr?=
 =?utf-8?B?bmpZaTBjaDdVL2J0MGJvemlJRkxYUEVHVUtiT0pWK3VnWlBwNkt4bXBjbUMw?=
 =?utf-8?B?dFAwZk5sOWp3RkoxdnRYT1pXeXFQUkYyN1hKb2xIRXR5c1ZCdkdjYmdZZk9Q?=
 =?utf-8?B?WDlCVktLWGRnbXNPWFVveDcwS00yTnFjSXBkOFZkVTFzbElVTlFJWmpVcUpp?=
 =?utf-8?B?Szh3N1FKTStaVFJIUWxDMDNjN3V1bEVvK1BhWWJNR0tWV3Y0MlJKQTBDNE9V?=
 =?utf-8?B?OC8rZDFvZnNueGNXVzgwUU8wK0N5Y2RkcEx1Qk50T1FHOTZlRlRTS0V6bGVM?=
 =?utf-8?B?cEtzMEJuOHFmOU1tc1ZRTVlSWk5BSzc2K01JZzZjeVdOcG9na2JrRGx2RDU5?=
 =?utf-8?B?dDFacGRaN1JCNnJYaElVRTZvNzVyL2ZLYzREb2J1R0g5ODU4RDZyRndkSDVD?=
 =?utf-8?B?SXByQjNnTkNFanpKaVQ2K0MwRDNIblY3TDROOUE1WFN6MjNMS3RzdlNZRnMy?=
 =?utf-8?B?UEVNRElkTm5FZFlqRkdaLzJQREc5ZFlmZ2VWMU1vbFcvRnN2MmpFc0w2YmF1?=
 =?utf-8?B?MHMyZjNOVnR1RVNuZHBMZ0FBSk1OQTVTWGRhVktsZGRiTXVBSnFmb0FaK2JT?=
 =?utf-8?B?bDJ0YzkwcU80M2NrNFhJS1BUSWNMOXpDSUEvSDlEcm9UbnYvakFrUFgrK0p6?=
 =?utf-8?B?ZTdrVW84UmdmOE9INGVPRGxDMFVCTlQvZFhSUE9vS1NXYkJuU09pdkpPL2pk?=
 =?utf-8?B?Z0pSN2h6ems3Rms3TnN1a25GV1grenJMb0lwWG53cWlCdkhMaGNNK2JVTTVo?=
 =?utf-8?B?aUdSYmN3UzVPbFB6TXZNcWpZUTJZR2dmYU1YT2hlSnpiNkJTcDFQc045S2Y1?=
 =?utf-8?B?VlhBOHdiZHYzM0pwNitCM3hUYS9sUVRoWmVVOXV6c09XMC9pMlJhTmV6eXl0?=
 =?utf-8?B?Z2RqRkJ6VjdkZ0JJUHYzdkhTNXZLY2NjU0FwYTVzanZLNGxXZkRicjZOMmFC?=
 =?utf-8?B?dGF3SE5XSklzSmpoRUZLRkV5ZTcyQ0xEaGU5T01MRlJqNHBmZmVOZUY1dXp5?=
 =?utf-8?B?T2RBZHRudlJZcGo3V1pSOTFtaTg3YXFsdGVCckVmSjBYNHVpUTJOWkd2KzRP?=
 =?utf-8?B?UzM3eXl5R05NMWk0OW4xUllsUXcvOVBlclJFZkJubmdlSWgrZThyeTUrcHo1?=
 =?utf-8?B?NTI5dTdNOUg3VFE9PQ==?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?b01HNTlLa3RiVFhMaElVbkNNUDI2WHpBalA0RlJ6b24wZVZZWVBDNHlnMW5k?=
 =?utf-8?B?WTNLWEYxTEdjblA0YXhoSDRaaUtuVmp2OHIxWW8yYmxSTU9UbzEvUmYyT0Fr?=
 =?utf-8?B?ZFU0aVo1VlUrd0ljdUh3T2pjUlE3SC81cEtPUXZSOVJRM00xbUdjSTJCWGlv?=
 =?utf-8?B?RjBGNGg0ZUZNMTgvbWo0eU05S0cyZEZKTmdjaVZreVdLQWdaL1JYWjdZejAy?=
 =?utf-8?B?Z3E4d2p0d0g3K1YvWlhiUmxjVjE5eENPeGU1dmlkVVo5dTk3VE1HdUNQZzR2?=
 =?utf-8?B?dGtNTE1kRmFpTExaWGcyRW5VMGN1Z2M2UERmSW9Zb0hiMmZrYjk5NlRmaTN3?=
 =?utf-8?B?QjdSSTExS3dRMXJlbjBFNi80SzVxL0M4WFYwa0trcUlySkNNZ3RYaFBmV2xS?=
 =?utf-8?B?Z0JDWEd0dUsrMVB4SmZpbmNuVjhIeDNLS2dyN3lsOWp4OCtXM3EzOS8xNkUy?=
 =?utf-8?B?bWVMRGs4NC9SeWdNd0hiZ3pkSzF5WGVwTWFsZWRLa29ZMVBFZGs1dFpLSHA1?=
 =?utf-8?B?ZEdFY1YrekFsQTRPZjROelIzNjJmcFlSakhYbUxraExnTVE3NHhyM2g1cC9p?=
 =?utf-8?B?OUlubnk4UlFmMUJmVlhJd0xxNXZwQWJNamhrYmtjTEFZZUdHeEZNQmZsbFRW?=
 =?utf-8?B?RmxCanRiWkIzNmhpNFdXbUFKOEt0Qm9vZ1BDci9xNTlSN1BncWFJaWFpOGxz?=
 =?utf-8?B?QjRpTmRSMUt4OWdCeGMvWTBBM3diMzhtUnU5NU1VTExlTmdxakdXclljdnNH?=
 =?utf-8?B?b09rK1dyWFJGQkVQNVpLT3Rpb1JYRTgyMCtGQzJLa1gxQXAyQUx2djlqb1Uz?=
 =?utf-8?B?YlB1a25pL241dThXdlByc1c3WDRtOGloWUV2YzFhemtRaFlUOVVMMFZFem9n?=
 =?utf-8?B?ZERLR2svOEN4bXY2OVFnMDU1Zjg2VFgrK0VYK2JOdFZEOHhObkRQMGMzM2VY?=
 =?utf-8?B?M05HUlljVUxaZjRaQXptdEswRTF2NGRjZ1RjNEpZVmhWczFFR04zd3hnall4?=
 =?utf-8?B?WVBmWTFoYXphUU1VUk4wR25kWW40K0EyOFhBV3dMRFZMRHBpdTh6Q0dNcHNt?=
 =?utf-8?B?MEhPRWdJNWg3WHpyVGJQaHN5QlpiaGJneWF1OG5Zd1VPR0E4UWNGY2ZCcGdC?=
 =?utf-8?B?bkhkcUNjMmkrVG4xS1hOMDVlekpVNmVZSmlTRzZGK1NVc1hHUlZyYVE3dThm?=
 =?utf-8?B?T3BlYlo4K2ZiRCtwbHpBUU9ZZDJoK0JIQ1VnWkEzclU1cjNHakRJUEtteHNE?=
 =?utf-8?B?QVJIc3FyNjQwTWIxZkJOaUx5ekJZYkJFdDVFTVgyc3gyZGFyVFk2SndkbWl1?=
 =?utf-8?B?U0FuNFpLV3JkUUY2MUJZQzR2alFVMFB4dmJxWUNDMkRvOUV4MDk2UlQ3SjU4?=
 =?utf-8?B?SVlUVXN2ejlidmM1MCtDQ3NTVDRHTWJoRitIOXZSaDNFNWFiTnNmZTUxWkds?=
 =?utf-8?B?a1NQMSt5YVowa2k4ZHdRMnZtQ3VuMVJ3U0RCVlY1TWJNZzJhWEcxYUhoZElW?=
 =?utf-8?B?b2hvQktpd202V0plUTlzZUtydE5iMFpvMm5xUnhNWXNzK2VaNmVraUlWYnla?=
 =?utf-8?B?Y0NBdi8vWlRGeU1GTWhNd2FzTEc0Ui84VUVKOVZmcm5lUllETUxkRW9mOFBi?=
 =?utf-8?B?TGVZKzlISjl3aHBUODdhU0FhV0tWRlMyWjJoc05vNlIwdlNGTzY5ek9UZEl4?=
 =?utf-8?B?MW5TbExLNHlnUDc2cVJ5OGNMc1NkZXVLMEhTTGVnOUdMdGdYMHcwNFdDU2JI?=
 =?utf-8?B?WEo4V0FJK241akpGb05pNWlhSzNEOVFKeVlYSTkyTmQvc0pEYlJxSWltN1dI?=
 =?utf-8?B?OWZyeU9ZTnVPWDlSNUdqRFNoRi9iWmcxSzVhWk9DRURGMEwwUVVqRmsvVTdQ?=
 =?utf-8?Q?xU7oAkNWsPhiK?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-4fb8a.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 005c2a93-a250-4d3b-8536-08df5b8d8a35
X-MS-Exchange-CrossTenant-AuthSource: PA1P192MB3260.EURP192.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 15:59:18.0496
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBAP192MB0889

Hi Andi, Hans,

Sorry about the threading in the initial submission: patches 2/6-6/6 were
for unrelated subsystems (max17042_battery and media/atomisp cameras)
and were sent to their respective lists without a 0/6 cover letter.

I have split the charger support into its own threaded 2-patch v2 series
addressing Hans's review feedback:
  [PATCH v2 1/2] mfd: intel_soc_pmic_chtwc: Add Athesi RT80 model
  [PATCH v2 2/2] i2c: cht-wc: Add Athesi RT80 charger support
  Message-ID: <20261215211327.11875-1-kkituyi@hotmail.com>

Best regards,
Kennedy
