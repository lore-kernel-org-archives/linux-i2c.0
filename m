Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796043359;
	b=AZmRw6TukkcZenS45ZY/VwL6em2VVl4tb3402MiBYVKA/UoAVUyNNLnUq3BNoH8WIrNe
	 /NMlaTWlbLs0tM3a86xYZC5KRL73Pq1rSmmQmWzv0Gxm5pzNddOMwSfQ9C3mkjZXkkhBU
	 tt+/mVEqwn1o8eWvMhN37bYDRqU+Ow1dEnjz0q7P/HIv5iCNBaDkxyfjW9QdFnlLCtIL7
	 p1iJfhTdnXqQfNmH10NeiU0Ejq1Xwe2qVD6sgLVW/mdnNAWdD7MXzPIuaFsQOdp7t3BAy
	 EqcyHSll2/E8ybEH5RymOkBRhkK7ALZc/AMX7a6Egf5YIE4xmn2nVJXKb/AFiovKeDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043359;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lj0mwPjSWYxxb8TrgxMFpiJGwCGpJK3AQ4yJj3U8Vew=;
	b=iJnF079dYlJolgoXiNdy4r5Bg8qTVhaGMlpNVoFyThS0lRSt+NJ8Afqr4W8CTCd09H/Y
	 3wRHfulsW+Fpk9xciuXxFqUajQwrNCWVqdd6YBPyEFDKcN5UbHsezVrnISRlB6wpPdV5n
	 7schiPyKvkeje37TtiLqtblGZjSOHW517nGjC7Sie053gKdjiWcMZdeckOuJ2N8qLa3b6
	 tEDwEEmBWYRn54JKpTRIvma5teOSbjgGGOsMfEdnOaiRRCCGX83fHTaBylGxMU1AWbqKu
	 0PpcPApCV0ljqYJbBmxcNP8qqVVAzPvgbVdiJWoZC97cdM4LJU0WMlaN/C/4IBc1n7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T47pLrGc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dd2RYbQb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 238DA606A31C
	for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 12:55:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 238DA606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T47pLrGc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dd2RYbQb
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9Xkic3935371
	for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 12:55:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lj0mwPjSWYxxb8TrgxMFpiJGwCGpJK3AQ4yJj3U8Vew=; b=T47pLrGcpHvEJzCa
	I9NRoFjtvhvFSYAGSnebfwhyYTj2ARk2GxYWmWLCNRClDmOQv9UMDLIMQgpjtuC3
	SG4uag++vrNK3ejIqvk+/yRKLUYUgt5Izym6Qp1X8lpJnTP6WzC3sk15uJfXk1LU
	AcvGbmqLlp7BJqSMRwFZoRPS0/k71gXhstPJh29Evz7PEoEKiZMJqhn/HnrFcXmX
	1NQHwdoopZG3WzHmBzfJBx9p6O6c74jNnij6yX9TRAabvihapzsHuWTiDpKTVRHn
	r3Kq9AQO5ecwjcZBvdZm66zd7SyiUs2Yy1OwBIlsFp4T9HRCMB0MLDWOzT4lJ7NU
	XohPoQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j8skyjveg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 12:55:57 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-544019b1831so192303261cf.0
        for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 04:55:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796043357; cv=none;
        d=google.com; s=arc-20260327;
        b=AG447D0wU0TthbJY4g4/+HkuuWO8VT8ArorCl3/0VZMpNffLaeAD0Onl/qjldzZt+l
         TosfLDVO4WevfapG/clDiV7mSIh5K9yz13OzpSDONJbteisDdQ+Z0ly+GVwCQJrSfKIC
         ANKduEFUylD+KlnF4jdh42Q7pXNo+5/NQvsVgSRCYH6476g5NuWK0g5xmn3DT59ypHiS
         dd3VyFUCko5moXjmS8pzmHi4aeqyr/klx3x/o1RQTQbph6zcwFtPprVk8m1OG7pFq+Nv
         HflhR3HnTYutFeOq9QkfyDgaKoohz2YcM5ravEXF9ubP431ntm3RJGobBax0B7Sg3DJr
         sJDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lj0mwPjSWYxxb8TrgxMFpiJGwCGpJK3AQ4yJj3U8Vew=;
        fh=1YKe/yLxBgNhrZ9ylYop4qXj6co5bLWSs5ca75wXfcU=;
        b=JI/UR2lqpt7RIZ/W/+Kn0Ns1n3mi/Yg6vG4KeeNT0PjI3pc+mn5C3giHMS5BrKnqsv
         hVh/jVHnMSGMGohJxGB+jpydOQgQn9kgYvre8NlLFOutjcPAIxQ1kyHlhDXlRrd4O2j7
         EvGMzd6B6ymdorlfzeiJs1UgjZzjTDmNDSdroTjH/8Oa1ND/aD3+zMsMqqhDRG8yeEco
         7gUU+2ak80IZKmLuKDYwLsslGVraJ+/kF5nVnowTi4T8YpvOrH1iHaXR/1FkEPNTeO/D
         AHR5BkAfKbaFICJM8Tys75PeT/14UxjGal02iIolKLowb2jP4hg8OcQJId3OWDSydzKn
         CHkw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796043357; x=1796648157; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lj0mwPjSWYxxb8TrgxMFpiJGwCGpJK3AQ4yJj3U8Vew=;
        b=dd2RYbQbg9uzcRvkGJcqEM5tkXXoJr07gWS13HR0RUysjniTM5TMRcSsz774bzlRb/
         N7Eo+YIQt8l/VZ/j2I6aiJ4CAGOpVjEkGvOLxWLtXO7fDvvvL+fWskKyJGNSSq5m452O
         UhKXbvdwCJvpCg9sEEfH/MEECthXlCuX3nTsOuOYQnNxPAT6Y/LEv0raC8B/cujRfZVu
         IvUYI6mhSJdadGAx1f23dnm7FnDT1ol4U1wmQznSRtZQogljFB2DByR/cvC93NM9/npb
         Asd0yzH2pwgsCP+MHm5HZPr4pehAyKZM+GJkTYN/3zz/2kS5A5W0o3qTgi1pc58Hd/iT
         9Zrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043357; x=1796648157;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lj0mwPjSWYxxb8TrgxMFpiJGwCGpJK3AQ4yJj3U8Vew=;
        b=jSA0oQR7sKXY7k1dSOIwb9dbNmvMqgDCC4vagPP6uljUtcy6+1j7OROQTbirjJwlAN
         yh3aCAyTfdbIu5bXyrD6VzQf8bEFuLeeyFbrsgy5It6b6sBPHoh570F4iz66Q23/0tFz
         ZSKHVL6c73itL2W/0rSv8B8VSGObZVaoHpL9/VfW/4hTa/ZUlhnA7Vl1kRvegmn6oROe
         tU1/+zQeauVQEnFnDI6p9SHAfwJgZl3679JrvJbCR7ZLS4UECMnykYVgZGh33kP+caJH
         9IYS2/ACUOTeOrmIxYYNOoD8pIt9xAY1YTgvHGBuaMR+SYQCqDcMiVg7hzFvjGjVBpSs
         XaZg==
X-Forwarded-Encrypted: i=1; AL+hErHAtAp9NbGbVcktTeweCz5c0uLLnSmlCP+47/wTd1a1hcEk151rrmLThN8uZ6joGp+OWJDt4llNdBM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/I0EMZS/vCKTf+ORs07c4FiERwppOxV0AG1fpHDicH25vNaa7t
	hKWJAqhbWnOanBlaJTI+jtx6HcReolx6e2JHw0MwnKqTg7+xnj8hA7JudrpgOedq53Qav8ZktP3
	jxL+KHtZrBraHbzBwnhNEHF72fKPQi3ysRQcSd3Lw6NWRelqspg6X/y5IQfxgjr/YgpFP1RWnE5
	VLs8+ucuI2EH9qYw93yrZjK0UT3dD8h152G+Veeg==
X-Gm-Gg: AZFdTZdDE/5ntStm/y8LEBxO9R8Yg9KHCCjja6dyyYkBd7ivNhI5b0u/njHz8HCiviO
	FNjJmkRuPj9giaziEOAMmF3MzF/k8V9w9GvV8/4/y94NEhz8roPzYQxRdcH15dzh+5+iKLjzEgF
	JGGqV1RBlvhgJoKL9/lUqNR+/K3wbf7esTTObwWg73I6PKNHc0ONHmVnwxen4fZXTfXZxoPJ0WH
	tx0imE346dSPAxw8AgBmDVVmrbhPiDLHzuaIzw3fWbfhhsd66olApWdXfrv6yexT+SGK1bQwreU
X-Received: by 2002:a05:622a:308:b0:55b:f621:e7cb with SMTP id d75a77b69052e-55d76a6e9eemr663798071cf.21.1796043357128;
        Mon, 30 Nov 2026 04:55:57 -0800 (PST)
X-Received: by 2002:a05:622a:308:b0:55b:f621:e7cb with SMTP id
 d75a77b69052e-55d76a6e9eemr663797581cf.21.1796043356593; Mon, 30 Nov 2026
 04:55:56 -0800 (PST)
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130-cci-rpm-fixes-v1-0-45d80c6d6548@oss.qualcomm.com>
 <20261130-cci-rpm-fixes-v1-1-45d80c6d6548@oss.qualcomm.com> <57807191-484e-4835-8c20-bd56c50c43e8@oss.qualcomm.com>
In-Reply-To: <57807191-484e-4835-8c20-bd56c50c43e8@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:55:45 +0100
X-Gm-Features: Aa3M54pQs7oKF5TaFrzROlCiiJDq-COl0G3jkPRRzLc7ZvH3HP4hs8f2ovSza1w
Message-ID: <CAFEp6-3BKAg0241JfAw0GPMJvMQ1_9dMBYxXgcHc288VVDgpdQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] i2c: qcom-cci: Hold a runtime PM reference while
 halting in remove()
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Todor Tomov <todor.too@gmail.com>, Vinod Koul <vkoul@kernel.org>,
        Wolfram Sang <wsa@kernel.org>,
        Guangshuo Li <lgs201920130244@gmail.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MSBTYWx0ZWRfX2fylC17gKx5t
 76Z9ftaETh9nWr/N4WGqNWIsoHowizLB+I1ooVX6jqfQf/Ra6HIFbCF6wi34H5JlOCpbQbt7G/c
 PAF7BaMm+d7wWlBLhyJVxdcmhWyCBjh67DeFb3GKfGx+0QO+56dJIDCZElOzHxossAnd908L81U
 tIhzjOvG3vwCaExG+wtLJDLQiUDxR3lxMYA4TRIR7QmSMX9y1WqKuZwXwW4dXrQDsJW1LliRnNF
 QkR/rkyjMk9JiAUoFivBuSU+WFGMHI/MUFqzGF1PQ3TBoVbG+CNMnhhFij9SqpLg9vI6JC6/SWS
 wEpR4/FLEWH9humkZPEfpXxDb6D9BhasehKsnBVrM+XOwKJ9fA9skk/P0YG6GtrT8nJBinvKUlW
 25QLLXZC7+hoMuZUr+6FMVA8wYcM5U0qu0PZsTL1QG5nHEcpCkjt73ezZp5KGyL+Hs4Uj/Md6Pn
 AbR1/bdsWxPO24ubjmg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MSBTYWx0ZWRfX3rbkREQMkxSF
 4giTcQTy9xUBOFngggYkpsjxbup3XjN3Es3EweiIOwJIfkqJMTu1c03FGN0JxFJjC3rk5sSWmVf
 1eCfgyTERc6DayELGVrOLqkxUu7du8k=
X-Proofpoint-ORIG-GUID: 79XGL1XGOP5yJ7GaXJG60pDLLJHk1bjn
X-Proofpoint-GUID: 79XGL1XGOP5yJ7GaXJG60pDLLJHk1bjn
X-Authority-Analysis: v=2.4 cv=Ie4Symqa c=1 sm=1 tr=0 ts=6b0d725d cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=UD6jFWV5_MqAamJTNaQA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 suspectscore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300051

On Mon, Nov 30, 2026 at 1:41=E2=80=AFPM Konrad Dybcio
<konrad.dybcio@oss.qualcomm.com> wrote:
>
> On 11/30/26 1:32 PM, Loic Poulain wrote:
> > __device_release_driver() drops the runtime PM reference it holds for t=
he
> > device before calling into the driver's remove() callback, so by the ti=
me
> > cci_remove() runs the controller may already be runtime suspended with
> > the CCI clocks gated. cci_halt() then does an unclocked write to
> > CCI_HALT_REQ and waits for an acknowledge interrupt that cannot arrive.
> >
> > Resume the device for the teardown and drop the reference once it is
> > done, skipping the halt altogether if the device cannot be resumed.
> >
> > Fixes: e517526195de ("i2c: Add Qualcomm CCI I2C driver")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> > ---
> >  drivers/i2c/busses/i2c-qcom-cci.c | 10 ++++++++--
> >  1 file changed, 8 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c=
-qcom-cci.c
> > index 476526b099c3504243fb5c9ee2031a68b8acc02c..9f6d5c3a28e59df6d206d59=
9a71b9c60f678c2a6 100644
> > --- a/drivers/i2c/busses/i2c-qcom-cci.c
> > +++ b/drivers/i2c/busses/i2c-qcom-cci.c
> > @@ -814,14 +814,20 @@ static int cci_probe(struct platform_device *pdev=
)
> >  static void cci_remove(struct platform_device *pdev)
> >  {
> >       struct cci *cci =3D platform_get_drvdata(pdev);
> > -     int i;
> > +     int i, ret;
> > +
> > +     /* Ensure the device is clocked before issuing the halt requests =
*/
> > +     ret =3D pm_runtime_get_sync(cci->dev);
>
> You may want to call resume_and_get() instead to make sure the
> device is accessible and bail out if it can't be. If you want to

Yes, that would work too, but here we only want to skip the halt
sequence, we still need to unregister the logical I2C adapters and
complete the rest of the teardown.

With resume_and_get we still end up carrying a condition through the
function and handling it again for the corresponding put, so this does
not simplify the code in that case.

> be hyper-modern, there's even cleanup.h macros for runpm now

Will take a look, thanks. Though since this is a fixes patch, that may
complicate stable backporting.

>
> Konrad
> >
> >       for (i =3D 0; i < cci->data->num_masters; i++) {
> >               if (cci->master[i].cci) {
> >                       i2c_del_adapter(&cci->master[i].adap);
> > -                     cci_halt(cci, i);
> > +                     if (ret >=3D 0)
> > +                             cci_halt(cci, i);
> >               }
> >       }
> > +
> > +     pm_runtime_put_sync(cci->dev);
> >  }
> >
> >  static const struct cci_data cci_v1_data =3D {
> >
