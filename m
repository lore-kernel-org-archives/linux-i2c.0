Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798401595;
	b=wu6TaZe8csy4R/snWfs8pBoDgWWLInzAKqOsRDEvU7+d0S12950q8xZmavca1T1aj2vE
	 4awSC51LMysvDwH1Ux1G6N6dyCUogo0N8KxYCfvelkKr9ncq8Svk5KZmRed72T0zJEvmT
	 iy9x4vOEgdLbOxSCMuS2P+DXp+a56S7kM3LuSPegyjv9BtBwPGzC3kufO922YaQWn4DUR
	 Pd+QV2Oam/EVLt2z7SlnUwhAjkYLTgz0i1VkwCkbr/SrCMe5esxALV6hm9Q1OAQTSxZnV
	 ML+0OiqLABLlxS0KZdHGuA8xmKqii8BM7JK4Fuywg697yqUCoJxUqAKUfv74zJ7QdSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798401595;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zZFN2wXOkDl4jCz6+PVAR2eWjmjeZ9pPcConLfHmQ9Q=;
	b=nYgeD7ebXp1PV6gvhWGdArYw+TsOTy/t51Xq7nZPRj/IYO6st5gluJRb8z3GiUxWofsn
	 uxUqMQ9rE3lP14mJBD7egRT58HoaH1yqDoqEbkEYHiYWMGjFppiIspuwNeP9h494pmOF2
	 xpa2zrn/gPIPkI9KtuwvEx3IYpufnPeNJz7nt7+55SQV0TItAlYSl3jLMpXyL9SSldczm
	 yEP+Wo3S2chKBgznKul4ljZLUJLNSGljdTLpwP9euGHkyvT7/UBSJKq5gDg61ygxyyAmm
	 JAWGR8R13IRBjVAPyEyKYn1ZQSlWZOQl63mcNFNrPMKmDyzpqoVspSR2lKoPqJCNuGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qx9B5pu9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEC5D606A31A;
	Sun, 27 Dec 2026 19:59:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qx9B5pu9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBA0F1F000DC;
	Sun, 27 Dec 2026 19:59:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798401595;
	bh=zZFN2wXOkDl4jCz6+PVAR2eWjmjeZ9pPcConLfHmQ9Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Qx9B5pu9Rss/2CdidWsKyGhFGnIOkw47UIxh51vW7e2Z40D8W4FSL6KOSwRlwfiUn
	 MAmpTT5r0SnTa9OBWt+ExKlj1G1AcWN7JYWke1pGI61FJwycnJqC/ZY8nToBAwMC+H
	 AxHEKv5lq/Tz2HqgtuOZ09VrkbZ4ozy77qw78DafujVgDCFFje5dhwHzNtbiiA/0+t
	 M7P7oARauJBElvtNLBaHrZhgoE5yW9NyOEdhXiDPFyk7CLnN3Bxlr+GayI9KazdtTv
	 5IAWFJz1yuiAwjTlPjHhJB/3CBSV59iC1xlwYZLGSbklU9anP3XXkSUDMcbSsemFbw
	 eYygMTRKls+hQ==
Date: Sun, 27 Dec 2026 20:59:52 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: "Pino M." <piinostudios@gmail.com>
Cc: aniket.randive@oss.qualcomm.com, mukesh.savaliya@oss.qualcomm.com, 
	linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org, regressions@lists.linux.dev
Subject: Re: [REGRESSION] i2c: qcom-geni: 02d9f7b8324d breaks I2C-HID
 keyboard/touchpad probe on Honor MagicBook Art 14 (X1E80100)
Message-ID: <azFtwQ0_GJflnMJE@zenone.zhora.eu>
References: <CAMSbv=78da4TBE-Sjn8wS-b+fNtrPFnRNWbQ9-Zc1GpO1c24TQ@mail.gmail.com>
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
In-Reply-To: <CAMSbv=78da4TBE-Sjn8wS-b+fNtrPFnRNWbQ9-Zc1GpO1c24TQ@mail.gmail.com>

Hi Pino,

thanks for reporting this.

> Hi Aniket, Andi,
> 
> I just updated my Honor MagicBook Art 14 Snapdragon (X1E80100) from
> 7.2.11 to 7.4.0-59.fc46.aarch64 and lost both the internal I2C-HID
> keyboard (a84000.i2c, 1-003a) and touchpad (b84000.i2c, 2-005d).
> 
> Both time out during i2c_hid_probe_address() with -110:
> 
>  geni_i2c a84000.i2c: len:1, slv-addr:0x3a, RD/WR:1
>  geni_i2c a84000.i2c: I2C TXN timed out
>  i2c_hid_of 1-003a: nothing at this address: -110
> 
> Looking at the qcom_geni_i2c tracepoints, the 1-byte probe read hits
> the new 300 ms floor from commit 02d9f7b8324d ("i2c: qcom-geni: Add
> dynamic transfer timeout based on transfer length and frequency"),
> while the device actually answers after ~496 ms:
> 
>  i2cget-6833 [009] ..... 524.783092: geni_i2c_bus_setup: a84000.i2c:
> clk_freq=400000 clk_div=2 t_high=5 t_low=11 t_cycle=22
>  i2cget-6833 [009] d..1. 525.091211: geni_i2c_err: a84000.i2c:
> err=-110 msg=I2C TXN timed out
>  <idle>-0    [000] d.h2. 525.279880: geni_i2c_irq: a84000.i2c:
> m_stat=0x08000091 rx_st=0x90000001 dm_tx=0x00000000 dm_rx=0x00000000
> 
> Setting I2C_TIMEOUT back to 1000 ms via ioctl on /dev/i2c-1 and
> /dev/i2c-2 fixes both immediately.
> 
> I also opened a Bugzilla entry with the full details:
> https://bugzilla.kernel.org/show_bug.cgi?id=222489

Can you please confirm that CONFIG_I2C_DYNAMIC_TIMEOUT is enabled
in your kernel?

Can you also share the exact sequence of commands you used to
restore the keyboard and touchpad through the I2C_TIMEOUT ioctl?

Finally, could you please test with commit 02d9f7b8324d reverted
and confirm that both devices work again?

Thanks,
Andi
