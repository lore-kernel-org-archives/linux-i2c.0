Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009880;
	b=WgJEvU9ZTAsxC9p8WdYLZSVgQKeEZjv+v6CIrJX/chN1dp3lcBbDSS3dXSGweJoSWFSQ
	 WxUhS7OO4AXLbdy+RNd5X2qNAtjeBptOd0IZWQoBjBz7AO7V25CsBIYQo2fm8DEb1+m+p
	 75xZ22NWEmtad+HXCI17dIAxwyVkuCvKXwhwV6EfPEOURmv0OyJPskagkt7XQGjJbEvWa
	 HJPDypuAzbVhhpNlDzqzfDgcYDQKScAXB+zZX++x6mYK72Xn7VC3u9xhLX3KU7o9vz1JJ
	 dnqYUDN7jzqgfD8amycWX9zwj0v1SX9eMeHULyapi10qYSbNQfBHzJvnYWJUmCuuwTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 From:To:Cc:Subject:X-Mailer:References:In-Reply-To;
	bh=9U6BGDxsdPPsVcOfCEzbl9FRsKnyf+NSxFwFnhkDihI=;
	b=cJfhZiSbuPmbBUq57NPCHgEsOnh9WeSyHGWvjcruyFL9qfa8lb6xDbD6qoQVcn/p2EMH
	 13qUKBGW+02PRPtV56xw14x2G33hLHZwPmqgKL/ZTDClb/BBS/JpQxH3Q/sgQF0Phjl/x
	 ONnq0xSnu4/IUIPc8sZHGlyxuOzjAEm6ijb4njUKAj1IIYsNS2SSeiJbsMQc+ph4Gvd5Z
	 27EpLgtCfDmDYF7fRWVC+HTVs2g9i69gl9A0KndzwJDKH3DFyR0ilP3rl/mGQJjnkLpI/
	 vCoOnpdWHuacT4qn9M/hwj9uPUJ9xtSFIaysd6kuIOggXDmq2KrxLeZUjs2UpB5+v1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nexthop.ai;
	spf=pass smtp.mailfrom=nexthop.ai;
	dkim=pass header.d=nexthop.ai header.i=@nexthop.ai header.a=rsa-sha256 header.s=google header.b=YK3+oSFG;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66F15606A31D
	for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 17:24:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66F15606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nexthop.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nexthop.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nexthop.ai header.i=@nexthop.ai header.a=rsa-sha256 header.s=google header.b=YK3+oSFG
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1aefd1bf74aso646581c88.1
        for <linux-i2c@vger.kernel.org>; Fri, 11 Dec 2026 09:24:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nexthop.ai; s=google; t=1797009879; x=1797614679; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9U6BGDxsdPPsVcOfCEzbl9FRsKnyf+NSxFwFnhkDihI=;
        b=YK3+oSFGRl4/OhjUjq7CEmFw4kBSJ+QPPARI5AgGnzXqdE1FctNZL2QvkkU4XfGITT
         Xg3I9+Viwv/NCZVm4OxYEueYFJCkMZfLWYYIZO5gJlWDAkm4wfE4eAVIT0tZEzqafLRt
         xikplW8Xgu+GFo3f4Ob9hUDZ/Lj8tSyM8w8Hn9Sl6NFNF1VP2uFSH9vzWOHiA6UFfJE0
         K5c2F5DpLJBaB2vosIO0WTAqBIy2rwvyehS8KBGMS/KSpGVSIrz02O5swi4mVuRx9he7
         G5r/uTTK8dTlzh30wa6hkh9wctSqoqJncTYLUWqMOSJIbERZK9IQKvP3m0IqtKx6yDR3
         s+lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797009879; x=1797614679;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9U6BGDxsdPPsVcOfCEzbl9FRsKnyf+NSxFwFnhkDihI=;
        b=kSGNLIFoVwGFP7+8jpMcAPK0r7/QIU5/9PriQJdnBTyk/XIcC/QZu+T4n9wZg37g7/
         pSbC5071vWu4wcyYTbZyPCJ7ry8bHHItW8D/MIb9ScIhUItXzDLtDG/YpiatZ1KhZaX/
         zJ3DtsBJbV9kb24xGpI/WF+fLb0dFrZoCK6rk2Sd+HnSZQBBNPP8hw9SEJJyE+yvVW1J
         X45mixUiqg8wnq9Wjpj09MOmUBOqB1WB15YXS1UUXXwqiencTqAJ3V3ukfifLmOUO/9K
         aSfJiH8pLcMupyOtZjUueNzA4S01cjpmmKow51SV5+Fqsgd8bPsLRkqyrIUGbKqu1j02
         FldA==
X-Forwarded-Encrypted: i=1; AL+hErFosLL9QyYZg+3z7BrCO+4yDl9uVG+qLsAvdqT6PCmp/k4crKbWxtrGSEuP0waQboLsJLLHyEAEkaE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+VVV1PmVwCZAuQDWsLJp0CrzlLRzrzsIeT91WkoG+WUFH3gA28
	snD8rxIYKDtdYwDQG/a9kHxWWNaef1yRwdiMomvZHunk+BCzWv803EiVyymFisOB0r8=
X-Gm-Gg: AZFdTZcGqwRS1w+ESLwI6LBNI/Eb7OMzbpEE2jFvaLAq51cpkyKFGXP8bLFLKHNX66U
	ywiBK4cVPp5M2NFySF8eG1IRP3opw5j1bOcRUi+qQ93ybqF8N0DTo5GysR+gCXNMqPznY5DOiz9
	O6VGHtt1Q6tlnMNd5ffmbQUj5jgi8cZW6q6C9eySCO8gmqlZLiJYhCoMtpqBEPp1zprlSudCW4O
	/g2i6h06zXfDfba3dNF7kBKoUFulMbwVp4+zYUFDKZnEDU8DdGI3032siD5+dXcib+eSR1k7Wcd
	T5jjMXM093l1dYsGqwjCbdahY26p2KI9abLiewareOo0ZNElhq4DV7ISgmj3cClWUI1BFUlmNNY
	MyTzcVaI13czGnnhcF3eurEiDPAADie2md7uPblMqxpufysDeX1bdjpetL8cmd/OjUoIvvKwXJr
	GxrZ+1u5B2UYL92v03zS/HwA/dlaGL9JzsEcj/fsR0JX0Bp4G3EwPM9kfjYkZvFvvO8vOylPXpq
	WOS0L5Uxoy8Md/uMe2C7eecaeVIQWFqdz7iBlRigMU2jZeCi3LLj6Opy59OL67V2J814j0mKF13
	3Ymzfiqns+k/GvoqJN4iBegPLAynb3i7qJoSo98IOlSmms7M
X-Received: by 2002:a05:701b:21d3:20b0:1b5:4d7b:9ea8 with SMTP id a92af1059eb24-1b618ecd649mr1575077c88.20.1797009879028;
        Fri, 11 Dec 2026 09:24:39 -0800 (PST)
Received: from localhost ([23.145.140.5])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c276c1sm7476602c88.9.2026.12.11.09.24.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 09:24:38 -0800 (PST)
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 09:24:37 -0800
Message-Id: <DNI2U56BQ10C.2LJR4QK4TU3QZ@nexthop.ai>
From: "Abdurrahman Hussain" <abdurrahman@nexthop.ai>
To: "Abdurrahman Hussain" <abdurrahman@nexthop.ai>, "Michal Simek"
 <michal.simek@amd.com>, "Andi Shyti" <andi.shyti@kernel.org>
Cc: <linux-arm-kernel@lists.infradead.org>, <linux-i2c@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, "Sasha Levin" <sashal@kernel.org>,
 "Siddarth Chilukuri" <siddarth@nexthop.ai>, <stable@vger.kernel.org>
Subject: Re: [PATCH v2] Revert "i2c: xiic: defer RX_FULL until all trailing
 bytes are in FIFO"
X-Mailer: aerc 0.22.0
References: <20261008-i2c-xiic-block-read-nack-v2-1-76735ed0b0bf@nexthop.ai>
 <DMJ6JVD0I6KI.2DKEVAB8RYTO4@nexthop.ai>
In-Reply-To: <DMJ6JVD0I6KI.2DKEVAB8RYTO4@nexthop.ai>

On Sat Oct 31, 2026 at 9:55 AM PDT, Abdurrahman Hussain wrote:
> On Thu Oct 8, 2026 at 6:01 PM PDT, Abdurrahman Hussain wrote:
>> This reverts commit e6fe3ea04f0113fe4d47c03d76e03805a4768ca7.
>>
>> That commit raised the Rx FIFO threshold for an SMBus block read whose
>> trailing bytes fit in the FIFO, on the grounds that firing RX_FULL with
>> the last byte still in flight made xiic_read_rx() NACK, and so truncate,
>> that byte. NACKing the last byte does not truncate it: it is how a
>> master ends a read. The byte is still clocked in and is drained on the
>> bytes_rem =3D=3D 0 path that follows, which also issues the STOP.
>>
>> What the higher threshold does instead is skip the bytes_rem =3D=3D 1
>> branch, the only place that sets NO_ACK, so every trailing byte is now
>> ACKed. Having had its last byte ACKed, the target goes on to drive the
>> next one, and the STOP that follows lands in the middle of it.
>>
>> Some targets ride this out; others are left wedged until the next
>> transactions clock them free. A TDK FS1412 fails the two transfers that
>> follow any block read, so it never probes: pmbus reads MFR_ID as a block
>> and then VOUT_MODE as a byte. A Renesas RAA228246 and one RAA228244 on
>> the same controller fail the plain block read itself and the byte read
>> after it.
>>
>> With commit b7e6df2f52ed ("i2c: xiic: preserve PEC byte length in SMBus
>> block read setup") and commit 840d8acc8792 ("i2c: xiic: don't clobber
>> msg->len to signal block-read completion") in place, PEC block reads
>> pass at the original threshold. The PEC failures the reverted commit
>> attributed to the threshold came from the bugs those two fix; all three
>> were developed together against an ADM1266, which rides out the extra
>> ACK, so the regression did not show.
>>
>> Twenty rounds per device of a block read and a PEC block read of MFR_ID,
>> each followed by a byte read:
>>
>>                before                      after
>>             block  PEC   byte after     block  PEC   byte after
>>   FS1412    20/20  0/20  20/40 fail     20/20 20/20   0/40 fail
>>   RAA228246  0/20 20/20  20/40 fail     20/20 20/20   0/40 fail
>>   RAA228244  0/20 20/20  20/40 fail     20/20 20/20   0/40 fail
>>
>> A second RAA228244 and an Infineon XDPE1A2G5B passed every round before
>> and after.
>>
>> Fixes: e6fe3ea04f01 ("i2c: xiic: defer RX_FULL until all trailing bytes =
are in FIFO")
>> Signed-off-by: Abdurrahman Hussain <abdurrahman@nexthop.ai>
>> Cc: stable@vger.kernel.org # v6.3+
>> ---
>> A follow-up to my xiic block-read series, now in 7.3-rc as
>> b7e6df2f52ed, e6fe3ea04f01 and 840d8acc8792. The second of those
>> stopped NACKing the final byte of a block read that fits in the Rx
>> FIFO, which leaves some PMBus targets wedged for the next couple of
>> transfers.
>>
>> Tested on a 6.12 kernel carrying that series, against an AXI IIC
>> controller with an FS1412, RAA228244/RAA228246 and XDPE1A2G5B behind
>> it, using plain and PEC block reads and the byte reads that follow.
>>
>> The same happens on a second board, where two of four ISL68225s behind
>> the same AXI IIC core fail plain block reads and the transfer
>> after them. A capture of SCL/SDA taken inside the FPGA shows the
>> mechanism: after the last byte of an MFR_ID block read the master
>> drives ACK, the target starts on the next byte with SDA low, and the
>> STOP the master then attempts never appears, leaving SDA held low. With
>> this change the last byte is NACKed and the STOP is clean, and all four
>> pass.
>>
>> PEC block reads do not regress: 1000 PEC block reads of MFR_ID per
>> device, each followed by a byte read, on the FS1412, both RAA parts, the
>> XDPE1A2G5B and a further RAA228244 passed without a failure, both with
>> this revert alone and with Siddarth's patch on top of it.
>>
>> With this change a block read ends with a NACK, and so with TX_ERROR,
>> like any other read. That puts it in the window Siddarth's patch closes,
>> where xiic_process() sees TX_ERROR before RX_FULL and resets the core
>> even though the data is already in the Rx FIFO:
>>
>>   https://lore.kernel.org/linux-i2c/20261005-i2c-xiic-rx-fifo-v1-1-0177a=
c5f72d7@nexthop.ai/
>>
>> The two touch different functions and apply cleanly to v7.3-rc6 in
>> either order.
>> ---
>> Changes in v2:
>> - Revert e6fe3ea04f01 outright instead of moving the threshold back by
>>   truncated), and with b7e6df2f52ed and 840d8acc8792 in place PEC block
>>   reads pass at the original threshold. The code change is the same
>>   single line as v1 minus its tail =3D=3D 1 branch, which could never ru=
n
>>   (Siddarth, Sashiko): reads with fewer than two trailing bytes are
>>   padded to SMBUS_BLOCK_READ_MIN_LEN first.
>>   Sashiko review: https://sashiko.dev/#/patchset/20261008-i2c-xiic-block=
-read-nack-v1-1-94882af6e598%40nexthop.ai
>> - Link to v1: https://patch.msgid.link/20261008-i2c-xiic-block-read-nack=
-v1-1-94882af6e598@nexthop.ai
>>
>> To: Michal Simek <michal.simek@amd.com>
>> To: Andi Shyti <andi.shyti@kernel.org>
>> To: Abdurrahman Hussain <abdurrahman@nexthop.ai>
>> Cc: linux-arm-kernel@lists.infradead.org
>> Cc: linux-i2c@vger.kernel.org
>> Cc: linux-kernel@vger.kernel.org
>> hand: that commit's premise was wrong (a NACKed last byte is not
>> ---
>>  drivers/i2c/busses/i2c-xiic.c | 8 ++++----
>>  1 file changed, 4 insertions(+), 4 deletions(-)
>>
>> diff --git a/drivers/i2c/busses/i2c-xiic.c b/drivers/i2c/busses/i2c-xiic=
.c
>> index 5e397a7e63f6..76ef9c26ed57 100644
>> --- a/drivers/i2c/busses/i2c-xiic.c
>> +++ b/drivers/i2c/busses/i2c-xiic.c
>> @@ -569,11 +569,11 @@ static void xiic_smbus_block_read_setup(struct xii=
c_i2c *i2c)
>>  			i2c->smbus_actual_len =3D 1 + rxmsg_len + pec_len;
>>  		} else {
>>  			/*
>> -			 * All trailing bytes fit in the Rx FIFO. Defer RX_FULL
>> -			 * until every one of them is buffered, so the drain
>> -			 * takes xiic_read_rx()'s bytes_rem =3D=3D 0 path.
>> +			 * All trailing bytes fit in the Rx FIFO. The widened
>> +			 * condition above guarantees rxmsg_len + pec_len >=3D 2,
>> +			 * so this cannot underflow.
>>  			 */
>> -			rfd_set =3D rxmsg_len + pec_len - 1;
>> +			rfd_set =3D rxmsg_len + pec_len - 2;
>>  			i2c->rx_msg->len =3D rxmsg_len + 1 + pec_len;
>>  		}
>>  		xiic_setreg8(i2c, XIIC_RFD_REG_OFFSET, rfd_set);
>>
>> ---
>> base-commit: a90ee4305c4a5df72c11b31dacfdc76e00fcf78a
>> change-id: 20261007-i2c-xiic-block-read-nack-d2b735baddd3
>>
>> Best regards,
>> --
>> Abdurrahman Hussain <abdurrahman@nexthop.ai>
>
> Hi Andi,
>
> Gentle ping on this one. It missed 7.3, so v7.3 and v7.3.1 now ship
> e6fe3ea04f01, and any pmbus device on xiic that reads a block (the
> FS1412 above, for one) fails to probe. Could you take the revert
> through i2c-fixes for 7.4-rc?
>
> When you apply it, the stable hint should be
>
> Cc: stable@vger.kernel.org # v7.3
>
> rather than "# v6.3+". Sasha dropped e6fe3ea04f01 from the older stable
> queues, so 7.3.y is the only stable branch that has it.
>
> The patch still applies cleanly on current mainline. I can resend
> against -rc1 if that's easier for you.
>
> Thanks,
> Abdurrahman

Hi Andi,

It's been a while and this patch is still not reverted from 7.3 and
7.4-rc6

Please let me know if you see any issues with the revert.

Thanks,
Abdurrahman


