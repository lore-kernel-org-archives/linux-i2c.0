Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797311929;
	b=S7RFVp9oYfrQslZMqbgdP4bJgUwUbsGy6b8qpZP12swT/wqLieRl/jdxaEP7G36OWTOW
	 TnuoeJFkdOt7klGg8ZuXTMEaLWDaOwMAUDX1btAgaPRRt5N6Iudz0DfZk+p59ZusiSsiM
	 /XaylBod3ptuTsKn6GgP0AqAmg0KbOwDti7795F+5UlZFH689f1HfsPsquD3SyPT8O9KT
	 b0PwZ/p/h9C+O0R9Wa4TuO/vUk3RbU+w9yeCD+NJtL2izU0lwZ80iJjUVY7nFgj6PhtN8
	 BF6Dn7AVtH9+NXHWYW3SijfLjzBOTl7q620k1Z/NNzGdGum7V39SNoq6lT8eggER61w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797311929;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=DvW0SrO/nanteL5wmzTEVEp7aKu0S15UV7/ypbKC/p0=;
	b=rz0hsauU2lvjtknUYOIO4pWslHysXbj8Ww7rRr8KV6tHY3niJw8/+V5VMjhZMbHzW+Pu
	 UjxoBAJDvhnKGRqFdpu9M3q5NCHJqnAaSy+PEK6EXHWQS0uBpETaYiQG9gnmhE/3onkds
	 HemhjugtyfZFwPNVE/BuvRIpwylCheUftnlmuIN5UeUtRm8Hat63oee0/T5l3aYE2wLaz
	 /ODfYeV82WN/5BYRzY3YBGtgE48Mz3+UiwRNX+Oj9w9aDFplonEfDXentGVN6OrrNhSMV
	 U24neMc902PhPajzrBosA83UVNOmEAyiFhjrdBmoyZIUwvuwdJUOUQpgKMKyj4UGPnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsara.com;
	spf=pass smtp.mailfrom=samsara.com;
	dkim=pass header.d=samsara.com header.i=@samsara.com header.a=rsa-sha256 header.s=google header.b=KMefJ5bk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.175
Received: from mail-oi1-f175.google.com (mail-oi1-f175.google.com [209.85.167.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D09B606A31D
	for <linux-i2c@vger.kernel.org>; Tue, 15 Dec 2026 05:18:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D09B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=samsara.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsara.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=samsara.com header.i=@samsara.com header.a=rsa-sha256 header.s=google header.b=KMefJ5bk
Received: by mail-oi1-f175.google.com with SMTP id 5614622812f47-57e4bd7fb1eso135563b6e.0
        for <linux-i2c@vger.kernel.org>; Mon, 14 Dec 2026 21:18:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797311928; cv=none;
        d=google.com; s=arc-20260327;
        b=BRQRG/tXz/q49jdxnxyuqSl6/cuZ+kgYP0VL3L2XXaAVRJ6YOwmQL/3m5MYdMz833t
         wjgaQv11jIVLfA5/wQyKTbdxNuzLeeIqNb3ia3o5bqem3FEPauO9o8I30R/IxNL+XdfL
         UicK1I0E6nu3mspwB5PArT++aqCMNBNkG42Jq+9S4q6rp2K1Mv+MLuiQol4ewmg/q8/O
         gx0UuAJ23UUGbb5pNnE4pIQCANO5aROnjxnnwbo8JHmBT9EG7rHn1CAbx2cXZHGj9qvM
         mpx2rCZ/0R19QtdZJ6PCqLwapzmg4hmT4SqlZEFAutoffuO4aJqw8TGyU9dbaqncwHoG
         odlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DvW0SrO/nanteL5wmzTEVEp7aKu0S15UV7/ypbKC/p0=;
        fh=LQElmbDfLyCu6VV1c+IxVU73Y7x2lkW9RUKVmQgrqfk=;
        b=hYwe/kz3LooqZampWnQxOPlH6FV5espcY1rCbhmAw6IloBaulhqHXxUyudA1ebkmfA
         oL0aG3o1XTo1F9mgkbt/8BRaEuaa9GtjTFPotYGOS2ZRdLJj+OSzWfB5xu1yGJd2UYs+
         MUasFN7Gbs6opYVnNwkIsORd3twe156BQj61lDg15vAiI5JQEOoCLlIxV4PsDzVzqObv
         C//EPlUwor08sdJC0QlUNDi0ktT8knywFs3s7IH55BsEgnU4EAlz69Mga5hPeR7HkzO1
         2rRkI+46K4lKTuN21nkLub2Mpm+4sSmQtXXRbHzJhCs0G07gUvct9TU61UEUXsMZx3BQ
         VIVQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=samsara.com; s=google; t=1797311928; x=1797916728; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DvW0SrO/nanteL5wmzTEVEp7aKu0S15UV7/ypbKC/p0=;
        b=KMefJ5bkWtZfBIeEPX9JUaNpV18NzYQS6QKRlrM/HZ3bjJVZ3Hpi5beJenj0g+odKk
         8CVd6cXjDr7diNvwzlEBu6w9rtvR8rYV/vlIRfhriWqsPLFTPMS+tFd7Gd3rXaesDf08
         VT03A4Q3aM4zcxKyE0wgfFAbvFSrTQAI61ubImkt309arMbKGOEP9uOTta8rNpeqkoXk
         iBQ8q/wn2V+J2i4GxOapkbiP3ZWHL/Pfy9u6kSuxFfIV2+V4CcDbD2uxODZFPbMQn6VH
         qJ2mN/l870MrKe8MF5etk3IUXy5jhgLBeRYOmyQ5U/gWW8fyCOrr/p/JnRIBRekAM6Qs
         r2LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797311928; x=1797916728;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DvW0SrO/nanteL5wmzTEVEp7aKu0S15UV7/ypbKC/p0=;
        b=bX/cc0q7P63DzOTsFIrxKqtp2+jUj+P1jyBkC9JR//aIgw/8MLDh6oGTLdNypnBegq
         6CB1oSGjjvSbUi/3eIlxYtYIUp8y/hMEYEUlhZzoYcdQPCvGDs+PfFVEvN59OOSH8QD9
         AhpqzTGrWUS2OQ5HCBqUJ+62WTKXjp59+TQBfWVpJFmYj8fbLg+HMGzc+/BUfV8EGtXw
         c0YDspxw9BK9E/B59imGkX7Ltaf+pq9nhQHDaPz3KbWu/rrIqQiNrXPL8idJ7KP2JYte
         d1YSvI9EahgoIC6vFlFp4h0+alUU0JskSmKRWxnPmzMW9ZuHzcWSHlxaLrLq5YqdKuYH
         2CSA==
X-Forwarded-Encrypted: i=1; AL+hErGqM196W1Ctfunk5hYy4SyUu5ZorXCBmN6uUQ1S1oPWAfuumzxqEvtySdbnwnpj13Xh1S6gBU7hFqw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Qb4efAiEubBSrbLOak3wCxO+tyywofV8xem2ntXfMS3TgpNtk
	74EADUcigDA205vth0k/YGvWc+hz7YETMaJzB8ZRXSuZav86tIHXqBT17bbQP4mfCNbZUHW/w04
	Y2lJpDu8thJJ1AijwXoMN2gttMix/pViUBeKka4YJ
X-Gm-Gg: AZFdTZe2Kh2cOCKtK+FUlvLUx4vxScyoFkkn8P+XD0wxEZ7T6fYX6eweTUnZJCO7iDH
	8jpihWmUbZuyy2+WWmdT9C08zDPg4Ho/egRMaLeEQgBxGmIm7/AvUjhaKvZkufvQ7pG1Q/c0OoA
	J93rI10TmSVjacHhuywyeoKF4L/NG5PYaMxS+qCcZbdEM3teGzaKoYpdJrpgsA0AuJPc3GmdNpx
	JuPdibGKl8MyIG1p4dhyyGzoxe7QwFND3iMFKtquTy8BXRWsaEQkVsFJCNMf8CpsPWiB61t82fZ
	V68tiqJXa3gyNZylXNntKRkNNzvGR7Irubyh4s+Zzg/CjQH++oukUw4mBIJbSX2B1wzPJIS4LBX
	fjMu7//ga/0FB6Dj53XfULuaWVbeIks2deYJMSmbMMaiV79WQphc6YC65+p491emg1SfU60KcoR
	e4WJFdeHlo9oGZOw==
X-Received: by 2002:a05:6808:2205:b0:577:2888:47b2 with SMTP id
 5614622812f47-57fedbb08c1mr9347928b6e.22.1797311927843; Mon, 14 Dec 2026
 21:18:47 -0800 (PST)
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <DM6PR17MB3946A8A6E1893A4AB8FCB141C7512@DM6PR17MB3946.namprd17.prod.outlook.com>
 <ax-BjoG3RstEuS0x@vireshk-B250M-D3H> <CAKvMnUVBFpCbDf5sp1G_N41QRcXgOooL1c+KJ4Hhjw3Q8KaaDg@mail.gmail.com>
 <ayDL2slzdnB6vmKV@vireshk-B250M-D3H>
In-Reply-To: <ayDL2slzdnB6vmKV@vireshk-B250M-D3H>
From: Gavin Li <gavin.li@samsara.com>
Date: Tue, 15 Dec 2026 00:18:36 -0500
X-Gm-Features: Aa3M54odU4f6KrjIpneUJ1eN9nwhzkgJbsu3b3Y-ctQ4jduwFWxwMwJLcsAu3G4
Message-ID: <CAKvMnUWP8db_BO_BBmhk4AaCJXDXmHQpj-i=JD0vbAiDO9+TWQ@mail.gmail.com>
Subject: Re: i2c: virtio: buffers freed while device owns them after signal
To: Viresh Kumar <viresh.kumar@linaro.org>
Cc: "Cohen, Arad" <arcohen@akamai.com>, "andi.shyti@kernel.org" <andi.shyti@kernel.org>, 
	"security@kernel.org" <security@kernel.org>, "Morag, Shahak" <smorag@akamai.com>, linux-i2c@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Agreed on merging the v1 patch.

On Tue, Dec 15, 2026 at 12:10=E2=80=AFAM Viresh Kumar <viresh.kumar@linaro.=
org> wrote:
>
> On 14-12-26, 15:38, Gavin Li wrote:
> > Hi Viresh,
> >
> > I ended up putting into production my patch that simply replaces
> > wait_for_completion_interruptible with wait_for_completion. This suffic=
iently
> > addresses my issue of preemption via SIGURG when using i2c via Go.
> >
> > This seems like something that should be addressed by the host virtio
> > implementation rather than the driver. Adding a timeout here hurts actu=
al
> > use cases where a slave device emulates clock stretching for a long fin=
ite
> > amount of time.
>
> Lets get this merged first then. Thanks.
>
> https://lore.kernel.org/all/CAKohponsF=3Dv6SpMP_kRvr5ZtAjra7mgWpsPNSV6adU=
ud=3Dv8N2A@mail.gmail.com/
>
> --
> viresh
