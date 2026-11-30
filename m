Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796042305;
	b=q6NPKauO4MJE3IInD3zFM7ugTiOxpH7jq7EIORrzlSVsANMU8fpBLF3Rl1yhHg0+soc5
	 I3YNxiMUSyX9/k9RwcoazhCdY8RvdD15YpXt5XwKECMMGJMDRnoFQa0gAn6MQ9QUxVZUk
	 ryGAbne9Gc+Gfu5352MAR3qwQlnwa9GE3YLoILX0R0EDq5nWHpuOYrzbSK3CsSite6M8A
	 qkkIAvV26rQYgv62YD8scIea+hOt3iCi8PdKGZCFY7uyz8w8/oWFdcVbO0k5RWNjDXxNb
	 zLuBTbpbbjzihPsozjJ7oUkSoDKouTH9zDqjp6fDC5qx9hgAm0i0nrCjWe4KG+6v7pw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042305;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bvQDtmwvbMmt/39sUr56yBjdOSfLS2l+Vc/qSJkS8xA=;
	b=m1whompGaEWQYHQdqlqEApVtBMLq4Ri5ZJTn+CA3a91WKhNxP3y1QNrFlREEzn4cJuRV
	 aK5JnG2zokP5+iBfG7OlDKYT9D28UhIJAOzrepW5f6YOIaY42z8ihNtmkURO3E/gxo2N+
	 G4rWJtfki06Goy3HNUAzSR/P1YLh2tppwvYeJUJ564pnjU9B22/kFjq8f/AegPaql/ZzJ
	 wcHXzt5J+ywuQRWArbeg72SIt3x2inB9KQk0gIKz4xLmwFwdev/5U2NrSWVB7FJGYlqA9
	 Spsuc40+DW967rJiJIw3EoxmPtP/wCpbGhITaXYsjaBkQr6YryHy5CQtru3WSNXBqJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="pXFq0I3/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jdW4GTbx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F039606A32F
	for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 12:38:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F039606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pXFq0I3/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jdW4GTbx
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUC5O0h2957828
	for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 12:38:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bvQDtmwvbMmt/39sUr56yBjdOSfLS2l+Vc/qSJkS8xA=; b=pXFq0I3/yoEsW8ZU
	yvJIsFLyvMbnhWtD/iHSm3l+vWiN5w5vjpOKV8h8fTgmwepRMKvbr0AUiAT4Hr88
	kINfOugZ8OydxBaz6r7/Om3iKDxGAaIXaSNURnCnSzAwG5B1sClEel382/M/DDS/
	e1R6MI43st3ubZR8hDEQxFsyU7wLLR7L4/YNQ1QmbnMXrMVFN6m+9TSRns0I050p
	x6o/k57mCdsjxd/A/3al4wQsk00BSIdaFAjKx4zs6h3cDnLFrUqDLtp0pyDy8RSr
	pmggksHUfqh0RVDzEEzJ9MqexEgopSw0b/S7/UksauCUqwFBgjH1PSKzswZ3nDbR
	ZdSrnQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j98ud83sp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 12:38:24 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94967c6d4f4so1177199985a.2
        for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 04:38:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796042304; cv=none;
        d=google.com; s=arc-20260327;
        b=NN8EPjzNzoxhJVua8k6gSe1kLqzAq1OddPF7J9nZCQYI5fjO+jUSX0TsSZD4M3IxqB
         rzzesbn7nt8DAB4J0H+NPInfqygXM4YZ8NUUhKROxBlsVk8zw5IPmaPYh2U4dsIsboD+
         CAVcdpRYHf9ZeDca5J6YOF+91KkfaCwkba0rLhMHTyHOdx5pByY9wWqfGlgNtXZeCf6L
         XA/IKPtjeEc4GUK25GkpL3XZoYbDoA0ZcfQKrT6+stTNrAQ4Mo/bwz5kaHT2qVYz4hx7
         Y4luc11ssuchphNNZB3oc2/9oZTBxgQcV9qAaXl3lEJqqWceFZLPB3HThZ5GqyxBRP+m
         1+Sg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bvQDtmwvbMmt/39sUr56yBjdOSfLS2l+Vc/qSJkS8xA=;
        fh=tuFKi3LNI6qRQLoi+RywyVaSESboy0SHpi122vI+SLs=;
        b=Pg/HJjblzPnsbuHEeL5vVODAoxqNgVVrGhf2lTAjXEii5Y2yIpH6zCrUKMfYCmQjhZ
         4G0jQ9RSOLFZV15F83dWLRJ4MHBETtEd6gzEIBxs7y1Z5kk+H6UblSk0GjsxPFI+ma7b
         yyCFaqXJ2fduSbHDeE6C6rYFF7zbjLve21xrGZV0pAL1z8Z/QMq280FdxQQ0M+lWDLI9
         UYMRBOzfapXa5/71Wi1kdPjucgXLdCpojOTjqFKf0+ZhKxfpl4Atz8TABwBS2suNmt4T
         JNcsSAOI3Bim9PRTvTjkDKIZaLzf+6jmHHdzsRFgb3nnpUupL+lmrBrUuDrLP25w4L0H
         Vh1Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796042304; x=1796647104; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bvQDtmwvbMmt/39sUr56yBjdOSfLS2l+Vc/qSJkS8xA=;
        b=jdW4GTbx4ETsVBFNjmWpqOPtOAhVSLFasRd9NC77QdTs1xKELbg9tKyj2jSUkYxKLJ
         9QO3QtTFtOV7Lp3MJZgoML/64Ljj2WgllhdZBlM5KdU6xMjpaPd9s0kcVADWn+zL1MGd
         jRnYiLo+2FFkd1aHy4HSuc8+2N5fVMafQWVkAugScgdQMheFpgFjrgswRwcorBQrwVfS
         n1YcYD9IgcJYw8zVVejzdrgJ95xBDDO0MB0wIy0rqs7HeCh+YDTYCYmryGmvOCEwNQQU
         URNu1HDTJCI2jRpAeaww5qTrnds8LF5akXMzqy3n4FIzHjI48iz2m47AmB9O/Q0IxAKK
         PEfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796042304; x=1796647104;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bvQDtmwvbMmt/39sUr56yBjdOSfLS2l+Vc/qSJkS8xA=;
        b=ORMSGr9/tbb7C79HTWHnnARLKI4ipQ0ejJ1oLn7PLKZIqPMLz2o/icpbZpgvkXI2nt
         7fJk+GTcs7JyGqhO8Dvoisn4phSJgpDFjWPaV03JDRJtu276NpNnZmf4bMA4j/ON6UBl
         CWoi4UOWvOxfm7bEIesLvqKMFHfHKG/oqgzxFDimHuvQaCxusUBMcUe+mGCdyXEzn20w
         ji/04CBJ4FiQs0quA0kJwN6jrQNjFtXaaCr8ESY3+rexhar1iPfdHa8lUhtuh8xNxa3l
         4hyBNB1wYpz8W5mQxgoAv3nA8ZueYR9Wd+kAteWRkcyZyI3pPtpspppfz/Xi65Jw8euG
         4Hmw==
X-Forwarded-Encrypted: i=1; AL+hErHPixtzFt8TyL2MnMVtc5mrQ1/WrmK3OUC1+20WeW/LoGp9VdFNrp8ZQ8HmO0ANKiAAbL1h/eh5vfQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9bEwDiPvOVjYI7WLzefcFMTG7Dz4vB5tFrRLh9n4GM+fEIyft7
	8yPOgiUsHCDn2HBryj2VyjMkUNhBpiJKmTvKmpuTEDL9QiSl9iyIPT5l4XsIexjEUwfqkKZD7Zy
	OFubk/XJPavmCAuWs2WRYC40QIcjvVI58eNRmEVfsCJD1M03iSqlVCHzKVvTPynqV3hdEHUwA8o
	KdWJEB24M9U0QOMP8/Nlz7bmDQ4ftd2FSAXJXO5w==
X-Gm-Gg: AZFdTZcwy0/1FSdujWp76Z8h0IBmSki0ToELVz4jaSCHUoI0KVKej8s526Dt+vupApq
	F2FrJzgabmlwBbUbOoRgCkG0wZOnGpSXV9wKbl3rWFzqO94jIYmtwQo+/NMKwyntuP3VtxjWyqo
	hJDQuMMaDUmzAEIAxiRugIXxUHwlub1bb0XQyLn2U6mz2K7nb1q6LCOLW27Bhktl8PWqSfBZW4I
	EvpmtbhoTWejCYIeVrx4Oloi+xK0s62Nu0lSBl1jT28gvw2/GAfiKfssMMwcRLKLSg+wrArdPD+
X-Received: by 2002:a05:620a:7209:b0:949:ea91:b4e3 with SMTP id af79cd13be357-949ea91b849mr3488053385a.50.1796042303725;
        Mon, 30 Nov 2026 04:38:23 -0800 (PST)
X-Received: by 2002:a05:620a:7209:b0:949:ea91:b4e3 with SMTP id
 af79cd13be357-949ea91b849mr3488050085a.50.1796042303190; Mon, 30 Nov 2026
 04:38:23 -0800 (PST)
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130-cci-imp-v5-0-d2ac891f2bc6@oss.qualcomm.com> <26d867c5-c3be-4b40-a958-7e43e2f4c3c3@oss.qualcomm.com>
In-Reply-To: <26d867c5-c3be-4b40-a958-7e43e2f4c3c3@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:38:11 +0100
X-Gm-Features: Aa3M54pXS_I7wQRk5jmgoOfaRd6_-0xR5uGF3d_slN8IPt_5B5j8iBiK5fWqAus
Message-ID: <CAFEp6-142NTaW1u6tP8db+Vg2NaHxRAj0db4ANS9wq4KFJJkDA@mail.gmail.com>
Subject: Re: [PATCH v5 0/7] i2c: qcom-cci: Runtime capability detection and
 improved read/write
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MCBTYWx0ZWRfX5mjQ0GJ2sDhe
 EpXbEPzkO1r3upqJg6yuxGpYLzmcwGkh8SGSjKo59b47fTmv8C3gs7AyuXHz7wJGWRNIVBD0Yv+
 558qAtyP4DZE/8N5Y7qCIY67oEatyg0=
X-Authority-Analysis: v=2.4 cv=edqo7LEH c=1 sm=1 tr=0 ts=6b0d6e40 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8 a=uQR5PUt6VmvdMYCnmtwA:9
 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MCBTYWx0ZWRfX57suvrN97x9h
 hT8ULbxSlQcVDLm+Jg92xrY8a8HSgekqq/XLbW2NruwkLlWFU9pWyOFmBWPiuJNZJcgyCMyhXxh
 cMyN/nZFyXEnqHgSlVAMa8cKLBpRDcH0xVOJ+tkW9lw15DOjIA31q4cCKwYLr7BVy/dn/Ib+Oqq
 wsgyxVXxrqWOjKbKtHA94i5mR4VNyIrXbO4O1D5vdhOGI/DeRcGTU9oTUILfZK27YmKiDsukat/
 nQnDeOp7wIL2uX8mqr8KM6skHROxNBdA/RxqKHvU5ASQ5iLSVAFc8dpHgUl5gFndbr6wL79rHr9
 UfjE2/6Z/hFiuSgqnVoTlE2EHcfVOpYV+M3pYZ1qIxZCxymXIGQ63epEF6s9v9SviBlJyavG9kr
 urSC/z4KFypwcDucO2acbKpSBnWRer5sUp1ftw76ohzLCOBf4Wg4UMq4JiyN3qOhxvNEP0l4BIK
 Nw77o0Ahuh+uz4QNuAQ==
X-Proofpoint-GUID: mtOmLdzg-QK-EAaRCaYZIJvqrybVhksn
X-Proofpoint-ORIG-GUID: mtOmLdzg-QK-EAaRCaYZIJvqrybVhksn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 phishscore=0 spamscore=0 adultscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300050

On Mon, Nov 30, 2026 at 12:51=E2=80=AFPM Konrad Dybcio
<konrad.dybcio@oss.qualcomm.com> wrote:
>
> On 11/30/26 11:36 AM, Loic Poulain wrote:
> > Improves the Qualcomm CCI I2C driver read/write in different ways:
> >
> > - Capabilities (queue sizes, max transfer lengths, supported I2C mode)
> >   are currently hardcoded per DT compatible string in a handful of
> >   cci_data instances. Replace the static per-compatible structs with a
> >   single version-sorted capability catalog resolved at runtime from
> >   CCI_HW_VERSION.
>
> Sashiko complains this patchset fails to apply (couldn't find base-commit
> and didn't apply on Andi's tree nor on next/master).

Ah, I moved a few patches out of this series in the local base commit,
but this should not cause any patch application issues.
The series should apply cleanly on Andy's i2c/i2c-next branch (52ef84e575b0=
).

Regards,
Loic
