Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798025480;
	b=rN0TGCrv5uakfaF92cl0XZVl7SeZblOCmt9bIBRJKW6m4PJqKZ72FWtMgTMnyZZb60Oh
	 ykLhQJ+J0hZpykqv/J6FM7H5OzNKEHvDoBUkLXRtdWgSRjxxW8yKHIyYairHtlOeqJt9T
	 gqMSFR34LovfPO1QrgUb6C8vWzNd4mmY0Mi6RXaK6GzIppiV5/ohvLVunekVXZ5Iy0LUp
	 qnUfGY8xmKM3JMf/orkmsAWLoj0DIqaHpQ0vUjJUZ7EbSGb2s6qArUIc8viVxmD/mQQrX
	 ySfP6AF3XJfi8xeY/j69OiKvnQUHZuKPEazuo4qAZ5TGKzwThbU/bUye+p20/OJD6CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798025480;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=iR5PCEADJpUp/Z/Me6vJojnRYp/ZiELfmnSKSHb/wFw=;
	b=PORFyzlgsrWT+HHlbmZFBLWZ1TUj+z2OI+SdoPYWmfkZ+3LP1+0XXsBUC7f1MLZuNnzQ
	 SjCokNR+Bmu3KAxOaQ0rO1y5Istvtr0+fj/yfJ1T9etj7CtBwzD0aBSekUIlGJFS4KM+m
	 RPiVlMkcj/rklgU3pfON51fHYJpX/Dc+fLBvOxxKADam2e/QPFBw0oHKDihYgGKskFGwz
	 qfX4qrifL7Zx2JkcRQ4uOvu2z30K6niXIq4BJm8ejTxxWa4GWM784LyyPJ2+F1BEvsya0
	 /6DNLp24FJWQhAtKGdLkyZFB/KbTFOCGrGjcS4JYuQeozpCEPbhYQJ0PQpcifC77cMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EYPBkFO3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C2CE606A337;
	Wed, 23 Dec 2026 11:31:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EYPBkFO3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8E731F000D9;
	Wed, 23 Dec 2026 11:31:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798025479;
	bh=iR5PCEADJpUp/Z/Me6vJojnRYp/ZiELfmnSKSHb/wFw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EYPBkFO356fv04VbnYPuCePLNY563c1MCuoXRxK2oqWZFggN1EYBjIdyGScpVjnSd
	 gBvDXnSKFfPUMh6lBxH7PcUTed86eKhBSFMIkcBdBWtZHYUXDtcUa1imSXMPqh6Jap
	 T5UOSCxpeb0JyQTcGex55rhzwq5BUDoD0ajKY7LK7qSqnwcu2dFm/EM6v+I89XycTJ
	 +diJbqPvow+9KvZR/JW9N90Q3A/brjK0yTqpI7UAGefWlgQMhVRC1LJM9qX/EfmUB9
	 xYA035tRqr05Ai7TVS1LybtexurtPVH26xpcpHbCE5sJRyMiz7dAHnnb6Emn7fenWp
	 rZWgAzlX6ifyg==
Date: Wed, 23 Dec 2026 12:31:15 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: "Baek Kyu, Kim" <pocj8ur4in@gmail.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Mika Westerberg <mika.westerberg@linux.intel.com>, linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] i2c: designware: preserve invalid SMBus block count
Message-ID: <ayuw8NuyivXczmWD@zenone.zhora.eu>
References: <20261107081108.1046163-1-pocj8ur4in@gmail.com>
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
In-Reply-To: <20261107081108.1046163-1-pocj8ur4in@gmail.com>

Hi Baek Kyu,

On Sat, Nov 07, 2026 at 05:11:08PM +0900, Baek Kyu, Kim wrote:
> When a slave reports an invalid SMBus block count, i2c_dw_read() uses
> one extra read to reach STOP. It currently replaces the received count
> with 1 for scheduling and also stores 1 in the message buffer. A count
> above 32 is therefore exposed as a valid one-byte response.
> 
> Keep the received byte in the buffer and limit only the count passed to
> i2c_dw_recv_len(). This preserves the extra read for STOP while retaining
> the invalid count for the caller to reject.
> 
> The DesignWare receive functions were exercised with stubbed register
> input for block counts 0, 1, 32, 33 and 255, with PEC both off and on.
> The original code replaced invalid counts in the message buffer with 1;
> v2 retains the received byte while scheduling the same extra read.
> The arm64 i2c-designware-master.o build passed with W=1.
> No physical controller or end-to-end SMBus result was measured.
> 
> Fixes: 69f035c480d7 ("i2c: designware: Handle invalid SMBus block data response length value")
> Signed-off-by: Baek Kyu, Kim <pocj8ur4in@gmail.com>

pushed to i2c/i2c.

Thanks,
Andi
