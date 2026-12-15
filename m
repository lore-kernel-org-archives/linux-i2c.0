Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797311398;
	b=B7CKOXVP6w9JvVXuLpDAAajRo4faWdDoUA/xJ4GtL0lUc0g1gGj+Aevo4+ckLLTP22KO
	 ww3frqiW/NjGiIOwyT9yVHRF6XBxPtqcS8kb59AdtGoE9wt/+sWTuA5c02dN5MjTmXd3A
	 yArlviuCS6uuyqymU7AiNsupZXTDCPYTj9x1ETS8PSd+w8no0Oo9VNWXlhlGJpLeLu2t7
	 nX1uSYBSzgXK4/f5wpQZCfa6xjCOyXmhH51ok1ox9fUYfKz39yd/ccM4RMvcDmyuBgGkS
	 PjMxKhnsrnc09f2vgU6aS5AOYVPZYf0AeBEwdLq7FqhRWQiT8yHiZyIGUNaMXzAH3Jw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797311398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=GLKT6F6mBc44xHGRuWHKilhd8q8fBrGoVswMP/i0mgU=;
	b=vCCU8DaO9hHzHMK9jh+Y4GWiBKSD8NnVFrrLUwvymQPqyCpj6hcKvNLjgpFRj+3moz8Y
	 A/Mb5CxB+q0hx/mKwc7xX5ZqZz8Y5x9TyBOOX1BmYIJ+n5J+lhv9Awb/sbIWnBh1NergB
	 0e6k1Ec3teE1X/Y4OQyUTFMHKJfvmV6hkz1FmxRQ8r2SwrF6aLXdkRYeR8s1mxND9anb4
	 2UEvd4uaOf2xDxRMV6iKB18fjMjONrOWOej6Z6nF7b/7WA4WhwgY0u1M/OC6EZrTPXvNK
	 AyswxS+Y3tdLpM/PrG/EfLnpo+ZqshlG5Ks5JyFnAV0j2uaQryEwFofX4zTIf76t8yQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ex3GgLt7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5187F606A321
	for <linux-i2c@vger.kernel.org>; Tue, 15 Dec 2026 05:09:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5187F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ex3GgLt7
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c39dfe8f97so218766e87.0
        for <linux-i2c@vger.kernel.org>; Mon, 14 Dec 2026 21:09:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797311395; cv=none;
        d=google.com; s=arc-20260327;
        b=ccGAIcWu78zuivSFmrrDa3A+iTlh0xA678/a0Sc+oYWR44aB0htVl3CmyMqV8LJ2UB
         EWMgwdNu0gqhjskA7JItwEwxDD5f+BNDCqNIK0+wMJTGXAYfhfmL27jih8LCxxqSXWGs
         /3z1kaGE2F8/cCPq90fAHK9Oz+7KREsYc2j7YyfwnQNrMy6uY0nUupKhc1Np+8nsQZ1t
         IAOD3907xXF6pR4ek+qvQad81xBtA5Ov2Xqu/5D2rt0WHSIq7NqSuQ35JldqVX3CHLoc
         fn3iIfGb3KIsgF5cn279Z2nk54kREFCYIIIbtStmg0qYecWOnWGRKzU0zPQIYHvMSgCt
         ECxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=GLKT6F6mBc44xHGRuWHKilhd8q8fBrGoVswMP/i0mgU=;
        fh=bkcso/Gkbhp0Fhk6Talw50zD4rNTpeMWJmI03R3kb3s=;
        b=rcfWXSVOUWIlK8UkNWe6gkziRm4oCvYaxAVR1I8xHcWty0YLP88xMpQMsk7Gd/M8kH
         AYJHR9T4ZPhvpRc3h8yBhUJ5jr2t/kKWmOgK2vZbJxmXXlfHDVE0Hl8ZLBYmxZaDTi2A
         6gxN74pJqpP91o252ChQXXyYOyr8kJhq+5MEZ04iZMFlDPq6OBSpi8otzUy73PKDrkKK
         pA5xcG8hq6shfgrLjeKTfyz9DdIa6ET38SSzPhfveGhpI5sOpNQSjMGeBFKKvGOQY8jg
         g2AGLSU7idsQNwZmpKRBTFp/uwj/gFbgvHBGD8GIc7PQjvLbPggGn2e/7Xww+GpqyM6F
         1ptw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797311395; x=1797916195; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GLKT6F6mBc44xHGRuWHKilhd8q8fBrGoVswMP/i0mgU=;
        b=ex3GgLt7rGhsxpfKGKdS5oTAcH03alGlj1Rs+nNwp+y6nBkB/RxN/23EQJDQFAUVm9
         0etEI7fziP1UlCW7SO08ltK+DEdsJVCceYDc9xt4uzhlyHIzVrfNLrFjb5fmZoZoxhYY
         FEdLR1ZJcVD7fbfHF/KJHBJqoOqqoDK54rq4/PCj7ANTX2jTnefPLrpe1Gv9OGQxQ0q6
         q8l+6JNZ+k22n8SdpTlsnrVGN0NWVHmJFNKiCR2KKvYWEHssX2sfvOnlZpQRHqOKQhs3
         2JWLgF0yCa5T8RuXvKP8eQPVCUZrDNV5EBDhqGgn8MsZ8SgYBHA7RfD/ZTwPHRz5GuEU
         C4Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797311395; x=1797916195;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GLKT6F6mBc44xHGRuWHKilhd8q8fBrGoVswMP/i0mgU=;
        b=k1AcSKVGHaoWWLMjE/6u0GcoqU7PRvjtQNik++CFcg8nBx/Zl6FqaH41p4eXuvyR9C
         uHX/+ymVFYAwQpbXa3hfbcrx6wCP+kyIUPzKbFMv6TDzbj1lBfhOv88C5gl9dWRXQrr1
         4Zukob6jBo/TA9SogKzp49+aCAwit+29WQci2FDaMLv7jemF80JbwbXjtm0aKnc8LUXu
         0MKOYRkeHN9Su+L8TLv5gRjYdje5hwcytPKQPsyljEv+yd+cJfCUKmqRmDHE35x0Dqwd
         1poDaIvu5UT5vqq1PcYhrXoZ+/vzL5FTS6TCEyt2fCI9/nlAYXGdSBiMvMTxPau4+z87
         8HEQ==
X-Forwarded-Encrypted: i=1; AL+hErFatyV3rUoTnULxH08YkfPAEO/EZAfxqBAtpWYNTeTACEtX+22xfCJZDNe8tL8tRHbYLZJ3UVlziq8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMO6MF53RHgidHgvAHKoo/QYHE7T4y8auUYtWwLt3MAj1jrHkI
	M7agzyT78FP5iPLM0YrVnh1O0yziKMTx5TGDoM3KlYLFySHgedRNZmJ5w8ljTHRmGVTooIKPL0C
	kdi7Y9NGj/cP2nYVh8B0SLQOoeemTVOshGZESTwdSJw==
X-Gm-Gg: AZFdTZeRYNgBRvXLLPDr0qxZRYouEq4YpAb76x/erkvLIAyAEsjrhmxxpTrf9rtrkFu
	SMNoWvoSIMvYr6X0LO/m8wC2b7dSeyTQMMM4E7uKH5omLD18r4w/BH6oqre1w2jl6lRAqmN2GfJ
	2DilgTiCi6db9ZuqDGlV3gBptlLQrLKfI4MOG/9bMEWcmIrNX0aNn51UWE//p4WjnY4bY++sySg
	cA6Raq4lZLliODx8iOKFZkWdJU6RMwRtJH55rmS8A4K25H9mnThvU6lQgS2I/xQ5MpUjkEr6Jlz
	nVGvfcqQ3/gWGsJ9hppwmfzzJH8yiOOEPIEs1VSHTo6OsAUaFRdmA8RUwMJmfX/1/pA2Nn7BYp2
	cEs8rEbtEcHm7daPdl8GvtNGCWz82EbSPOmBq
X-Received: by 2002:a05:6512:33d2:b0:5bf:d063:619 with SMTP id
 2adb3069b0e04-5c518921ed8mr2341488e87.28.1797311394888; Mon, 14 Dec 2026
 21:09:54 -0800 (PST)
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260922050251.403857-1-oss.patchbox@gmail.com>
 <20260922011619-mutt-send-email-mst@kernel.org> <arWHzKEfy6HKMZr1@zenone.zhora.eu>
In-Reply-To: <arWHzKEfy6HKMZr1@zenone.zhora.eu>
From: Viresh Kumar <viresh.kumar@linaro.org>
Date: Tue, 15 Dec 2026 10:39:42 +0530
X-Gm-Features: Aa3M54phaWMKXnWs8LUH32S_vQ6hl5sr_TWVZkpSAa73slLDb24LAq-RIDj9PGM
Message-ID: <CAKohponsF=v6SpMP_kRvr5ZtAjra7mgWpsPNSV6adUud=v8N2A@mail.gmail.com>
Subject: Re: [PATCH v1] Revert "i2c: virtio: Avoid hang by using interruptible
 completion wait"
To: Andi Shyti <andi.shyti@kernel.org>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, Yuho Choi <oss.patchbox@gmail.com>, 
	"Chen, Jian Jun" <jian.jun.chen@intel.com>, Vincent Whitchurch <vincent.whitchurch@axis.com>, 
	linux-i2c@vger.kernel.org, virtualization@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, 25 Sept 2026 at 01:58, Andi Shyti <andi.shyti@kernel.org> wrote:
>
> Viresh, can I have a comment from you here, please?

Lets merge this first. I was hoping to get a better solution but
that's fine for now.

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>
