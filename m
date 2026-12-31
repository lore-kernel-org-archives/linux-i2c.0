Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798711639;
	b=xCkWRJC4JOy1iydJUPgSk/Cl7z7aGsl3KGHypeIxoSJ1dKNHGDUUlVopZNHU15W82ilv
	 yBe/CoBYpmb6LmAARTaEH0d+T7fQe+SxXEe779mfKIYqEbzUz8u4HocS8Wni2iOe5Uj9C
	 +jWwzvHEnwnNznRv8cQSnCDXfrUNmYMpJgcPKqZxJf5ewnfQbPIuKVOEgt9zlvVgDbjty
	 8n8JvePPzSWBYwohXymp/zlNaKZ30ShhhYCqELj0h8i/oqPB7i2Mrxly9/ECtndQNEAQq
	 3g/eAjr21v76JBJIs7/m/knoK+4Bjd+uYNWqctvjyz7moHRLLe79I1uy1U48UiTfwSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798711639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=i1PrrqP6U8elZGZmecJkz/9gYGEKvbCLMs2yoCnfJpI=;
	b=UF1GhYm19++lzUzIsITBl74ewmpPoRKlqEzcXb5hilRsl1Ja+0cvUjiKWV8rvIt76s+b
	 U37TMtvJAZfZnWabpmbd0exCVItmVfqZ1/mExtNloTfY2o7XNTCulW0BqBKlmLePIOooU
	 Gh5rGxAca6d0KjBZ3J9lYk5LTvK6P2xvzGS6IqN5Lh1fa56HsK1b3QpsSz2dg6bQc54U/
	 oTAp3AMubfwvKHawAQgWSdfHGsKXyW+NXbA+9FqVspCV9cZC5ujH/ehRqWjvNmOhGPYG0
	 3nEol3nUEPhlFQ4QqR9LnYCTDtOphOjZuqyOzcXSLL037Mtzz2+43xbRyQvAC1F606A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WXh5SdQS;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 974CD606A31F
	for <linux-i2c@vger.kernel.org>; Thu, 31 Dec 2026 10:07:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 974CD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WXh5SdQS
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3bba3b1ef79so4171353a91.2
        for <linux-i2c@vger.kernel.org>; Thu, 31 Dec 2026 02:07:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798711638; x=1799316438; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=i1PrrqP6U8elZGZmecJkz/9gYGEKvbCLMs2yoCnfJpI=;
        b=WXh5SdQShCCuAmBGxN5EapELJuVnRPqTaJOHR1ZZaBzsPkSH7ZYJeAdcOaqOcRB0Zd
         YkmKfDSpCl5zdCMVWBPZ3sOrwSLeVbNCmpYlm8tPrwhXEWsdIx8Wpboyzp4q12EgcvxN
         xy/QjHRuIRvAmrrzMNyjdWjpE9lBgJ8WKz4jtZvof9T6sve1xFT8jRG6p2eTTR2fay92
         /to6NVIcVpFxl1YC97cqb17N6xH3l3zYACCaBq5qKiyITh5o89N5mHdG/3v5DZE+zvqQ
         O8RL2mpcrWlUWCRdy47P3/2fyQvLoSTu7+W/VLKjTdlO32T2ucoJ5dsJN+8KC5fKkQpx
         hY2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798711638; x=1799316438;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i1PrrqP6U8elZGZmecJkz/9gYGEKvbCLMs2yoCnfJpI=;
        b=LDPYlMIuydwNlyIwuZdJ3Ej7vRIGO3eT+JL5vhJjaDSGgX6XIk/o/M2Qm8p4FGYyji
         CmdINKBbQHd7jgk2aW77FnSR5WZd5KwH+fUyCSvYqe4NuxaNdGW+hsNcz2KmXn8QO4uU
         aL2YVT+nGq+am1KHsnujq/OLf2YtS/ZuVD/4hA67zmDTvPjtWtvuw+X48/ZOBfkY+Phd
         dO+Jtgb419x46gMjIo7QLc2jp4+Dv3ypC1hOHav/6RmGP9qVxab/DroTAm/GUIhdLo0N
         GLjU2ihUVHyuWQuk9lJXJz5Gr2bYma5jYX2YDhk0JNJKr5Tx12A+ztF93pEPMpWcSYrk
         ddHA==
X-Forwarded-Encrypted: i=1; AL+hErEpuJ7SenCFVZCzBi0AuHvLWl0tqHxN+PTUA40SaHfcQngeKxoblwAIz6oXtv9w6Xx+L50N93+Ba7c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfjq/VlSAvq+8k9TXsGGyMXo77SHDLPp9Y/V0eHns6qgoHQzig
	sGu1kQ4wWzCbOBWkAGMCnVdUiFxWQKXe9SMTCHeSmzrCPrf4JUZ1VQpl
X-Gm-Gg: AZFdTZf95D/YKCtDRMvlu80btRuveVX4mVYJyFkW6A++4I6phrN7SN+k7RKwSWjyJbG
	e9Tv4FGOU5RpUfxQqSWrlaoczDu5/fwAy9eJWAVtFBpm2LaW6atI3Tw4tigq/AKW9TU975f5M2+
	f9sd1HTbqy8LfG1wKXoD6QLjuQaVWSkDSTCi0XZhFvshCEQfukxRGPzVOmacVEz1VkMqZqENBge
	wep6XgKpOmLmRZ6pvjMWyaMZ0mlC8p1cHzzKOPTBCP/EGYd8k175bhZk/tMpcpN1zveX9oLu1w9
	nDjbMv+rGrzsk2hga0rgrt0hxXRgzImwEt+zqMr61dRfJWU3ME2AY+E881AOG44t9pF3ly9uSvI
	EoW0zA+ofE+wVY9AaO7WFS5bwf4rePMH3pmQbYBu49fPIFUFVFxAaeL3et6VbQuRrOYJRpC/XCS
	f/8N3/6jBjb748HQr63IzYLpMicBVyULpYflJPc+sLTIDrIFBI6Bf8xGRmG/3J0Imca03urfjsA
	HfxT51txnDudRVnlEUAp5JKV1V82VXdCqvSX5I6sZkp3poajJ2muQOzRTyOqEEpqOZWHHC+rCl/
	wtZgDH1GMbxABCOFTW5DeupCKiAEhyA5DEK4ke1e8b+DOQBp/EGwcg8=
X-Received: by 2002:a17:90b:2f03:b0:3bc:9b2d:df64 with SMTP id 98e67ed59e1d1-3bc9b2de12bmr8124850a91.17.1798711637816;
        Thu, 31 Dec 2026 02:07:17 -0800 (PST)
Received: from Notebook ([2406:7400:51:8808:cd27:c80a:95de:fe8a])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4a09a5358sm5517701a12.6.2026.12.31.02.07.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:07:17 -0800 (PST)
Date: Thu, 31 Dec 2026 15:37:10 +0530
From: Dheeraj Reddy Jonnalagadda <dheeraj.linuxdev@gmail.com>
To: Rustam Adilov <adilov@disroot.org>
Cc: Andi Shyti <andi.shyti@kernel.org>,
	Chris Packham <chris.packham@alliedtelesis.co.nz>,
	linux-i2c@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] i2c: rtl9300: fix lost NACK on RTL9607C
Message-ID: <azYpTpQdOx46UQI0@Notebook>
References: <20261228134134.2873864-1-dheeraj.linuxdev@gmail.com>
 <661904301541e2b59696080024b37f87@disroot.org>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <661904301541e2b59696080024b37f87@disroot.org>

On Tue, Dec 29, 2026 at 05:37:10PM +0000, Rustam Adilov wrote:
> Do you have to check RTL9607_I2C_IND_CMD_NACK every single time when also
> checking for BUSY status? If it is cleared right after a IND_CMD register
> read then it can be read once before into busy poll, right?
> 
> If so please instead introduce a new function like get_slave_nack which is
> called in rtl9300_i2c_do_xfer before regmap_field_read_poll_timeout and a
> new entry F_SLAVE_NACK to rtl9300_i2c_reg_fields that is going to be used
> in that get_slave_nack function. And if there was a nack then return -ENXIO
> after the regmap_field_read_poll_timeout. Or maybe before if it is never
> busy in those cases?

Reading it once was the first idea that I had as that was intuitive.
I tried the "read once" approach on the router and it did not fix the issue. 
The reads from empty address succeed and i2cdetect shows all addresses as being
present. Hence, this approach of reading it everytime.

As I understand, at the start of the transaction, the address is still
being sent so SLV_NACK is not set yet and the first read shows SLV_NACK as 0.
It gets set later at some point and the busy poll clear it.

-Dheeraj

