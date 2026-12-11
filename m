Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000684;
	b=LuHlV0ieSFBHfJJT+dRdDprkkV65d57Zn8FUTTuQCHZZT4cFILiJtTLPmyczSy+/870d
	 BRxwR1n3OtxisQZQBb2+k6iYlcC0w/5WCthvYPI3a7A/HSNL3jxvoEQVkWTdwTvBXNgAz
	 hUwHYckMsFVlvTD3ukWtzJoU0BghcOFYZDDUXmMpGaAJT8epUXiL8au/YSt/YLaGf7H7G
	 6P12LttXP4CABgJs+5p8LCsF7BY9TNJgA2K52DM4Ncg1sqybc0BdvBhpO0/I7AFG5Kcy+
	 ljFgIH2BHep2Cg3OOpK6aPV72prX9Q6VH9h8Povw0PweY+vQ2aE0SGUNWLzSWp9oEMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000684;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IJ/BHSeA6n/Jq4z+kVCdBJNCGLn/v0tjN/ppYX3tA9Q=;
	b=ehGaekkB084EWKL2DRLKlK2SbyRNYEpsLBoTw4oY3tgFnmQEDJzotxxLJUHdJZHccLWY
	 6CxVHSHs2GICh96MLCNNW/WxEbHm4pxukRbU3gars85E6B39MUieDwI6AgO6AwnRe+C2y
	 8mpB5k5wAMVDK+gRSXSwTV8P9w9sDA7hqeIgGN778QOijp0taDvu+T4Z16Y2yVeylxgub
	 jejpkfUJmWqGkvJUKlIbCGm/4vrvv4PBuph+lJkePh7w2f1eoz1Gl65s+eNdJXvaMtWfi
	 Yh7Dl+OP2OYe9U5fK6TN69R8YN/0jNDavcXmyO1SnVsK+544KsD+0ZXFkqbgHPNpGsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SajLqjDz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E3AejV+4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 302D3606A32E
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 14:51:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 302D3606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SajLqjDz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E3AejV+4
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pWFp3513085
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 14:51:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=IJ/BHSeA6n/
	Jq4z+kVCdBJNCGLn/v0tjN/ppYX3tA9Q=; b=SajLqjDzFjbAmMXk+q+jGI81QLL
	pyJiLJa4YO008QwLE2LUWuyeDy7DmheFKhlMNUeUsWFcn25+b4XVLE2P1NRaIqCI
	9J7FO/CuiHt9Y0bhhFSRPHEWxnfnjrXhgcTkCYuRyeW3jz/Kuyu6h79HqJSoGa+G
	lJLMczAjYAhkNkT+4yP+feea1JFF6impUdBcMtlCg0B5EJVefIRcN2e8IKsChgOF
	CMaizWgjkP8s6m/BTZ0kYKTbNkGKQLsz5NAu86mF6jwS9WuJCLdilbuySYYsAegl
	YtErh9uBn9TN8ysZwijkDzhDASdv7bkyTqxfJmyY/Flet+AJVZH5GAdoZbQ==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hdbqc4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 14:51:23 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e28c8219d9so638809b3a.2
        for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 06:51:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797000682; x=1797605482; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IJ/BHSeA6n/Jq4z+kVCdBJNCGLn/v0tjN/ppYX3tA9Q=;
        b=E3AejV+4yFHh194gkVAZxhHgwx/XGzXoFriM0okaIXB9YBwVT1TJcwnY7Xr9lC/+tV
         WI5tbuSoFlL8ZGsQsKh+VTnbkyFdZfJXzKSbqRQD+YYxKkbdo1dpoNp+jb6GcFqOKHuz
         Ie+aOwxP9/80Jv5nunaIU6paMuAmEoIlCDSpMhc9XI6Q6jb2YQqU1y3stLMswjqNzWsy
         6CvbWBH5bKp2UZSfl6M8WChikO+bCvbwd2kTyV/3peNCKkT3Z4RzQrzOMj+f+Rbm1nTJ
         WJXnAskIgqroPptWeHCr+2syxjCbmYjk6MUtU73Z6VqsZnj+/NBhuiliGle7ioyU7mwM
         6goQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000682; x=1797605482;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IJ/BHSeA6n/Jq4z+kVCdBJNCGLn/v0tjN/ppYX3tA9Q=;
        b=FM+UF3SGSreFzD+1Go779eraC8nsH4p40EvFfCHurErHvFs5J3Xw8b74SUFNM9Pt4v
         bolFuUnDNKIRBt+4Mgt/TovxYZcPKcDaWeY8TZ14XPeIIV2eHnhtqAcXtrTtWJUiO9F8
         bV/8vJn+WsElDmzGpKNxpku44butzQ6VVlPNGmVVI8W2yD0sSqns2U/6v0CB9fAz0tBU
         5QhjINxF4RJzpKwMaGbsXS31zeFq93g3FH4IacFjs0hefKVCVFYYZ+vODgZ3IjUm+/Nu
         gfh+9G4Ove6QQv5uVzdVwhhg9jNYIMNGHgb+IaK9a0dAVI56HgBFPOcxAA9TyLEl6krs
         ak+g==
X-Forwarded-Encrypted: i=1; AL+hErFd+1qH/yysvvqJI1y1aMEMifJs34OX7Sio/NVNOkVrtRJjpELZMIaxBR4ojbu6gPWMGjyyMCqsP7g=@vger.kernel.org
X-Gm-Message-State: AB4q+uHS0eRu87ZHLttUv2GWk3oRu+eHRUobQyjhdspu2OPyX++WQiot
	ingoPo7ZJPZg8/IMSP7RuQJ6Pp+T9bP2vcStXMoHYc5g6zL5940D+kgwOyraKNfGymQBuY73Mb5
	3v42zSgBhziaf5/axMjbbaH3aYwSsKDSLKy++hEjl6INUQYk2e0Zeb5QY19GlNnI=
X-Gm-Gg: AZFdTZcBwwer+ophHTJa/VFf74ZwmDWmHFvzMELMqtthOsdvnzaJmCjvJFSrqTCSEOA
	LqBJkCq5lBmUWpzvky+ZB90eVi1MaFawc8vsBBZ3dlNk9iRJ51YzJt3MPzKWxjj//A0c1WHJ4pG
	0U97AiM99DKjzZTklThsrBiNX4mqJ9pgFoafk+/qNBkBWuElwT5KGvNEemq/oBy10dQJZpQ9Tcd
	chwBAGubf5C4tUzraLi/Ju9Uf8VqCVERJOevdm3JaMI2Kxz5x0z91qvdQsl4W66VYWBZf5PBljR
	gZFKyRdf1MfIwAXOjeo5uyLQMxgmQrvPRiUI45+PSRJb/tOTgGOherW0Y4+TyPtcr88Jp7vgNNI
	YiMPgJn0dzeO+Z2pAp8P0Inwo/qb0a853bfUgudEH95o9AhjgBYkt3usfeh0SCnLuj24jdf+jIG
	1LahbZews+KNSZJ1i4q0dPUNkNRGX12QZfR5VOU4kIy9X3vliOwPjlD1uO
X-Received: by 2002:a05:6a00:4b14:b0:8a0:76ea:36e0 with SMTP id d2e1a72fcca58-8e7c80953fdmr2914225b3a.40.1797000681941;
        Fri, 11 Dec 2026 06:51:21 -0800 (PST)
X-Received: by 2002:a05:6a00:4b14:b0:8a0:76ea:36e0 with SMTP id d2e1a72fcca58-8e7c80953fdmr2914203b3a.40.1797000681332;
        Fri, 11 Dec 2026 06:51:21 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f254cdc3sm1983726b3a.41.2026.12.11.06.51.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:51:21 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org,
        devicetree@vger.kernel.org, Bartosz Golaszewski <brgl@kernel.org>
Subject: Re: [PATCH] dt-bindings: i2c: Add compatible for Seca SoC
Date: Fri, 11 Dec 2026 20:21:15 +0530
Message-ID: <20261211145115.1256764-1-yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <0439e03884c02c9edbec89132b526aaf8f54ae23.1795517696.git.yadu.mg@oss.qualcomm.com>
References: <0439e03884c02c9edbec89132b526aaf8f54ae23.1795517696.git.yadu.mg@oss.qualcomm.com>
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
X-Proofpoint-GUID: b4mlJQrI596vJO-0TqNI2YWEuVmcpRKq
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1c0deb cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=srThSDHqxuAgB0g8VtwA:9 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-ORIG-GUID: b4mlJQrI596vJO-0TqNI2YWEuVmcpRKq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1OSBTYWx0ZWRfX+nwEw3X+8hHd
 GXJGIMwe188tCl2ChBjoaKW68PPbKOFiQPJUEz2hNMnuIcarsM58WXMFDoaecw1iKZyxHXH5Xl4
 NxVyxHc5AFUvXLmTvEsu0TvJ9tBReyugsG6DkxdqvIHYQRXA/mtZFs3DFuGbcsB9ziXLECg1cgv
 zX8cSYVPcydjYLC0QOVgOBHOlPt09hVOqVboxS6b4xH06E+1kB/PNGj/tJf/MuQgAPnXlVtHUqY
 SP5uwPyVTw42wTeg5O+YpCytT1x+a2BYSvL7Y8GwdFIPLU1AH7Vy/nmJZ9GUScwif0iKePXZNZ4
 rGTYnZ6mmBB+GF7PZCHBf5MvnimJvkJM9DxV7WT2OptaTzz1zLdXKiKBM+cDpfYROb8LaF5Snv8
 xAW71Ib7X9q5kQz7a0FHb5duLoNXhL7ybY9lXA2XztaeSv3FwQyxVkOsMsZtjBb3q+NncSeCpEb
 LY1RyILCLhrS8LMemDw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1OSBTYWx0ZWRfX+LG3eHFKWl7S
 UKRjyG8Gk5huuPpmBlmXwZQHDN6Cx+XeS8oY6FRvCcReNmVF2r6XqU70wUWOwrdDTW4cgOG2Hss
 A89vCSL3MOBOwMbxRJvlcoi2Qpm30OM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110059

Superseded by v3, please drop this one:
https://lore.kernel.org/r/4d9ff3459f7a72730278bf299177dba558014a9d.1796843191.git.yadu.mg@oss.qualcomm.com

Yadu
