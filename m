Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.39
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797586196;
	b=ffE5t5n7eaDwGOSt+xADvRDMqNuO+iSP1LS6ME5i3idQnHkkfLYNL8avEYWMl2CCfFj6
	 tPJ9qIhe/3DSjOPuqwbhm3fd0XWhEBmmpvWSUPYRBljiWdj08MzkFQhASF/kKrlwgUNNi
	 aql3jGBpx1Lz7bCnSn7WYd/tPwGwlg7bI0Hp/xmjemXeEWo0zkonYAUkiOou2Obsj1hYJ
	 t6+iMtZhZ3cNuIZo6yuck28GSqNYknjV/UGgGeWGneEdDT6l9SqUbFysfpi8uQ3NNjCuh
	 NE6TLrZ0Dh0HMIPSV7pWSkyjsNvRdBSc9AU7x0fHd8BVO7GrFBvX7I+pRWneAOf+6BQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586196;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=NnJ03ox8MmG2eOx1fbcRcM1fwABvk0bzHQMGXAlfn78=;
	b=KkqNZYfoCTtLqy8DhnNVu1IUwuTKIDEmfItxqja/U/nMbXdRsHX962TLoOe+D9A6+tC2
	 t2dbdIvYMzB9RiRv8orZ1MFqm2j2R1oqDQoPUZ4VcQ5GaYnIxY6ZQ8cDwcQtYriEwF17l
	 R7RFXL5aBXAcDZExsblvaJdhwPotLFdhUevbcHZ2U4m/D2IcH7FbQxTh+jcafWwU2Nhac
	 yHEM5yeInvToSWzr7cO20Uv9ckZDo6gYOYp4qLXoKqWHPey9chxyKSs6mxHHvuPfJbqGe
	 /nY9OLqGRivRWNxR98yERcKVEyeohgKZUUcX0yNiAZzt6XkWAHogRFfNS75xfbNJhBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=j10Qju4U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.39
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010039.outbound.protection.outlook.com [40.93.198.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4B77606A32D;
	Fri, 18 Dec 2026 09:29:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4B77606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=j10Qju4U
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NP6MNUZufyg/QUrlUqoWZxfjjQCqwsIpYAqC56yi3zNVUbO3nTrEqcUv++Bf6BYFNoOtt7I03/sME01/p2xAcVan5WeYDWP2xowSnuwSDMBofpUbqmjqkJ4ar3YPLtJS0b5aCqQWMw0V5uWuFfvWMtl8NPL3VAanNtLiXQI/UJf/JdY9cm7cQTgRxUfyUSYRqZo/PaTNlmpTAcFYN9hKb/X5d1MVNrzHW1NiG2K1esug8AWvGONeNs7jGKR0eqWtDuVbC7FobPIeM08Qlj7WrFC52agQ6UAuKwFU6OvJteqS+8TF8xVsV6p5HaKMgTfQrB5ERbIhap6NMx2LZSebaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NnJ03ox8MmG2eOx1fbcRcM1fwABvk0bzHQMGXAlfn78=;
 b=dNZe0cEEF/wD7NlRc3N/ijtOcpjae3Zar0JQW/lUdcqknuespM0gtMEJ2ve0DnOtjVUSxpDDOdtbntbxCsKgBPH2DzbHQSFNE5GiRJca3jSBzYAQt8VUk9ZvsxJwIKQD1oGIw5jIUSVar4yI/BShIjL2Y6UeZFjm1bq1NUX35ky81jFKAh5T9MKbweeUU4WcV0xU6MI1xtalzF8FzNX+WWuDYEkYWEdWZqoIgn4dJdvg604ceHErEqMDiA4DdOePevGw3WijVJ7o/Fbv0LDAC5RVkF34/bcFsGnWkjscpaaAfQqfr7JGQcXDKgNLtByYTcoh+gJg4fcuEMfgmeTRnQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NnJ03ox8MmG2eOx1fbcRcM1fwABvk0bzHQMGXAlfn78=;
 b=j10Qju4UFNVSW0IWkVEk/wsZUrvjY8G04QPmNs1F53PAbYM4/2by8m6rIi0Ft6gM/JU8E2TVw4K0j1/1X2vyV+FLQvTbBt0/UYhCOmnePmTevCFo3PialbCZyG3m0czNQx0aEgNEd0Y92c3e0EXSWsEfirVKrd9Dn0WeANWZ1JI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DS5PR12MB052986.namprd12.prod.outlook.com (2603:10b6:8:47e::11)
 by LV2PR12MB5797.namprd12.prod.outlook.com (2603:10b6:408:17b::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Fri, 18 Dec
 2026 09:29:52 +0000
Received: from DS5PR12MB052986.namprd12.prod.outlook.com
 ([fe80::4e51:5777:a687:af48]) by DS5PR12MB052986.namprd12.prod.outlook.com
 ([fe80::4e51:5777:a687:af48%5]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 09:29:52 +0000
Message-ID: <949fb2e7-9aea-456b-968c-41d31eb64e32@amd.com>
Date: Fri, 18 Dec 2026 10:29:47 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 1/2] i2c: i2c-xiic: fix clearing of bnb irq
To: Thilo Zirnstein <thi.zirnstein@gmail.com>, andi.shyti@kernel.org
Cc: linux-arm-kernel@lists.infradead.org, linux-i2c@vger.kernel.org,
 linux-kernel@vger.kernel.org, Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
References: <20261216110032.351321-1-thi.zirnstein@gmail.com>
 <20261216110032.351321-2-thi.zirnstein@gmail.com>
Content-Language: en-US
From: Michal Simek <michal.simek@amd.com>
In-Reply-To: <20261216110032.351321-2-thi.zirnstein@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BY5PR16CA0003.namprd16.prod.outlook.com
 (2603:10b6:a03:1a0::28) To DS5PR12MB052986.namprd12.prod.outlook.com
 (2603:10b6:8:47e::11)
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS5PR12MB052986:EE_|LV2PR12MB5797:EE_
X-MS-Office365-Filtering-Correlation-Id: eaf663a8-66db-4f8c-5116-08df5ce9780b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|18002099003|22082099003|261021123027099003|10067099003|261021121427099003|261009223327099003|261026140227099003|261009223027099003|261028144727099003|261009221227099003|261102123227099003|261009220027099003|261009221727099003|261022105027099003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	zrj0fnRVjaIDBra6qBiOyOErb3LSZPUcZp1epK2k0LZ+56tEsI79scmj0qF0fgJ4zwm0nji+HTZPYFyXFoKbkwdHgTrsiKLqVKshfJLLkGtGZdnevKUcKhpeHRTfY4NFoAfdhXhdZ+aWPjnNmjzCviN5nlVIp01CuzdAeVfi9JLziJQt0S65BBPR3CW65zaHS3hzYVGt43mBGgiAH/ChzaQopmtjv34pLiywpCi5bOhPVpTLVU9ytzKdZM3MO+EB8vr6zMb2YJVxqyF1hLPteH2Hbp0QAnwd2zr67hy9kUVexE0/GBY+YamiKXQIzACZiWlZy5NWQXUnjzLFdxM6zd7E9BeNzOFr4TELGpQEPKAnEVsQFpL+4vUFbAW3fsZIS1rhIXoo4mcJjQn0g6ZxfFZwWG5lHEjm0SBpoHS6zyH52Ix7NSZsCtJZr5m+4pipsOJ4edrEcWtKr8bdYhIU1ixPKm/79erJ0TkbZc9OWJsPP6c5DapIN1ofFJMc3oExOxMij0f/I/r45446qMIP+C8m+QsFjwGvmVY+CPt0pQj5iLkUEpfaGgQardiLiPziBhyjL542+iMCb5cp1pxNsDNlSNpsQD0geJUnIYwZRhGCblFJE9mjLISaXD5G9N8vKigOUuoY+0nW2YgX79TGVNy9jDNfrs+Qw6DZG909kGI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS5PR12MB052986.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(18002099003)(22082099003)(261021123027099003)(10067099003)(261021121427099003)(261009223327099003)(261026140227099003)(261009223027099003)(261028144727099003)(261009221227099003)(261102123227099003)(261009220027099003)(261009221727099003)(261022105027099003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?a1FaUWVidUE2YUsrMWpyREtKcTFucldyQUhpRm5UQmQvaFpkV2FHall3S0Ew?=
 =?utf-8?B?cENRL0ljRUp5eUxiS2F0UTc1cElWRHVCRDhPdk54Z0ZIdWZFNDdYVXRnYTND?=
 =?utf-8?B?UE9sbEFBeFc2RU8zUWoxRmZuRE1UWTVZUW1lcEhOdU1FbzZmMnRoaVNua3kz?=
 =?utf-8?B?SjB2a2ZZQURZSVBUS25ZVXNGVTljaDJXWXZnQWdDOTEvUk1vTWN4RU9tZUhj?=
 =?utf-8?B?UWhvUjc0YXh5TENNNUNhcHJvODNuVGxDbmtET0lsOE41eVBqaEdPWGdnNzk4?=
 =?utf-8?B?MkJUQW0zeml6NGtkWk5mczF5bDhXcmhWdHZzOUltSGVBNGNlN09JMUVZYWVm?=
 =?utf-8?B?c1lkR2Fvd2NJZzdoeFo0eWtqcnJXMU55dUZjaDliaWNHSE91STlXZndxN2R6?=
 =?utf-8?B?cWN0K0FGQzQvQVR4WWhscUVvWGtUalRLaEhvTTEySHM5ZGxQUGtrVE1yNDln?=
 =?utf-8?B?QWpobVhzTUUrRGptY0djUDZDK2NOTVVqbExaN2VML1lJdklSVkZwUHRVUlFu?=
 =?utf-8?B?ZmN1Wmtob3Z3eUdvT3lPdGUwRjFRaW1sdnhuZEJwcnZ4ZGVqOUVtdGpZT2dT?=
 =?utf-8?B?S2I0dmhJZWUwYlp6Ty83cHAvQlRCNXk3Qy90Mm5xVEZpVERiNkpYZXRUZGJU?=
 =?utf-8?B?dGdrZExHKzZvcnNKWHA3TmdFdnNPaDdJWTZxZnc0dDYxbTlMb2Q5ZHQwSnlX?=
 =?utf-8?B?d0g1cDQ2a0oxdWtEWGVQalpaOFo4TjBNRFlnZWRUOENOU2hKNWFpV21HRENX?=
 =?utf-8?B?aFI3Vkw3Lzh0RG8yUmoyeERTL2J5RGp1RDRKNHJMRFBqQURrNzZRU2YvRzBQ?=
 =?utf-8?B?SmdvUGFsbFc3bVhDZ2lOUkFldTl4SXhYZGtHSVhaMjBteXRBQVRxeGMvMXVz?=
 =?utf-8?B?RFdPdXhnOWdiU3lKSFJjMWlnT09xN2x4VEpoUzV2RzI4bjkwcHV0c3hJQ2pw?=
 =?utf-8?B?WDFIMFZacUo0Q2h6Y1pDQTM4V1VzclhwS1lvNm9yMjFQS1Mra0tDd0U3TUpz?=
 =?utf-8?B?TzRDUGpHM2FibzlrV01Ia2Zna2RJSWJ6YzQraG1BZmdNYkFtU0Zka1p2ZXpz?=
 =?utf-8?B?cHJtZ1VrNzlvU1NOUzRzQjZaZmxvbDV6cmtSNkw1UmJRa2RTL0dyNWlsSlFO?=
 =?utf-8?B?RVhpV3pmN3JiaUl3SGRHS2EwVEhHSnRSVFFKSEVUc1FteGdzL2U1STFhS2pt?=
 =?utf-8?B?cWs4RlBKb25sUGV1MjhwdVhjZXdJMzZPMWU2VnUyNFltUkxJQWd5a3o4M1Vo?=
 =?utf-8?B?VUFRUnNWa25RS3hyM2dwaUU2U296bUhsY3lRNEhsOFhlVzJwaXpxdEJDVFBB?=
 =?utf-8?B?NTRqQVdGWDdHcXAxcmRPR3RPbHJjNGgyWkZOYTlxYjNpNGVBeEVNYjhSM2pY?=
 =?utf-8?B?cS9XSXpGTDNxV1JneVVDMVpuRFBVR1hkaTRJbXoyUXc1UkFtRGtacjRDaEZU?=
 =?utf-8?B?cVZqS0U3V0d5M2hsRFFZckdlNHJBaGVpVkpIZ3RDTXp6UVFNWFZ0NWdZNUhP?=
 =?utf-8?B?QXNuR1BZODVFNU9VeFR5Qmg1dFRWOHA2aG5aT04zWjEzeFNPdnRWQUNodHFM?=
 =?utf-8?B?MVZRdkhpWUVHMUh0bHpENkJjV3ViZFFHOWxzckpVVVJVbmJoMnM4V1pxNFZI?=
 =?utf-8?B?UUU5TmpBdnZLeStkUXJyTHNKdG1JeDk4WXZ6SWRiMG45MWd0SFhYSldLL25B?=
 =?utf-8?B?dG9MYXh5dTlZT08wdkwrVU5nMDN6WVNnZXN5QzlzZ1doSDI5dzdOcjR0Qzk0?=
 =?utf-8?B?UlRqUDVCaTJBbU1zZUpWek5YZHJLZFhwbTlBeUg5ZHE2R3V4NXY5M0JsK1Ez?=
 =?utf-8?B?MG83b01iV3BXQWU0SnhYU2FPQ2xISlczZ1dZN05HbDlNQmVESFM3bXJReTBv?=
 =?utf-8?B?UFdQOWZRYjFlNllQRlNpMDNnaEdFZGp0aXRpaDZRaGRDa2ZrVEVTM1JleWxw?=
 =?utf-8?B?dWJQcFBxRnp4YlVlaGc5a0VFOHhJOXNrRjNWWk94WVRNYzQzTE9BaTMrcjRq?=
 =?utf-8?B?VXFCWjFLK05nVDJPWkNiWi9yTjBPdzNraXpyUFRCb0hWOHlleVYzSjBod0Z3?=
 =?utf-8?B?dTcxZzVXMFBPaWxWT2Y1c1FCQ2lVbU50bXdSODRyYytGa1JDZkkzcDREMEhJ?=
 =?utf-8?B?TnhGUytnTExzYzVKK1VsSHE4bE1oazRZZ3Y5cUlDWFdjTlZWYjJ3SWNUS3lz?=
 =?utf-8?B?cWRWWTdJbkFOalVhcVVJLy8wQXpIU3RmcVRaY0gxQXJHZ0c1SDJVSXJZUnB6?=
 =?utf-8?B?YkFSZXk3bjVQcXhoTG5BTGdPVWxaMmpwSjJZVW1wNzJ1ZStkajBBYW5oQTM1?=
 =?utf-8?B?QThtZGJuZE1VVTVrRkNqeDFyQ2lMTHd1QWlZT1ZUWE5XazdFOUUxUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: eaf663a8-66db-4f8c-5116-08df5ce9780b
X-MS-Exchange-CrossTenant-AuthSource: DS5PR12MB052986.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 09:29:52.2096
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8c4hG52YO6gQHZ64g4yQKsdouCcUzLvNUuuFVl4bbd0ruYKXnctGNbxQ4/Edh0KI
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR12MB5797



On 12/16/26 12:00, Thilo Zirnstein wrote:
> Add a function to clear the bnb bit. It waits until all preconditions
> are met before clearing the bit, or times out. The maximum timeout
> is set to the minimum I2C start-condition hold time in standard mode,
> which is the upper bound for when the bnb bit should become set.
> 
> Reviewed-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
> Signed-off-by: Thilo Zirnstein <thi.zirnstein@gmail.com>
> ---
>   drivers/i2c/busses/i2c-xiic.c | 40 ++++++++++++++++++++++++++++-------
>   1 file changed, 32 insertions(+), 8 deletions(-)

Shubhrajyoti: Can you please check this patch?

Thanks,
Michal
