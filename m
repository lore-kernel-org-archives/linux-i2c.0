Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984523;
	b=eTKOtfmW3ncFjUw9jQ2lJgAJMTo6iUOE1H3ifpd/+kMfemMxXf72R/ra3ADnk+uVhVVq
	 oOoI9DJU06QWtCpGfYYKFrdMVuSu/Ikze3N4jR+so+qfbf7/TEIiEf6TSSMrxYZeKmRNO
	 DspntKv/EVAfgccWQcN4SaKw3hZQjIcZHTQudV8IhfFrfdKPPb6EnmqmjPJeOEoBoDAjy
	 9ACJY9VUL4DyPPCgVFnF6CkELskBTbzLpEJeBi1MKRNO4nMZtPdfpvZ4lYo6TI9Tn2ey6
	 u8V15x5r1EMQnLkEpOvtboDzU9a4TKu8tZWKJnSvrsi/iI1lPvP0nBWHnXGEEAagxjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984523;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=9x1KEvyTr25o7CxKSSEqp+Lbm4cAevJuUOW7lMYLy4s=;
	b=W8SDGBOKJbe7r9rrZugn71b6ko8DTKBLzzE3HYd7JhmblPwROV+R3QuHcoyFWX9K0uDF
	 VBjs5Yo7BQAMZRSg76exRaABldsEYigW0/hPUg503VehafsPsB5E4erS8ehApfKkRsnAe
	 hfnERQ2GswHZGjiMIMdkE6eHqnrXqqKjShfm+LmEJObEw5Ux4omACWX6rVdQaVwewvvYz
	 J8vbmhW96mzaPaxMNGsSQPRnifWcSRNSVmVcHzn8XSJ+pGSUCJbkut1iuNm5VuR1kaahv
	 3NBvqEmuB5xmf3S/K7WTKmtqmqZL04hYQhV4an00i/Vr48TdYtVnHFDZUNza+h8Q1ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ehK4Aa3d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B82B606A336;
	Fri, 11 Dec 2026 10:22:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ehK4Aa3d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D9C21F0093B;
	Fri, 11 Dec 2026 10:22:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796984522;
	bh=9x1KEvyTr25o7CxKSSEqp+Lbm4cAevJuUOW7lMYLy4s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ehK4Aa3dmFMtCirJX4fePj09r/vDf0RlTbYIBLPJ8+bIwWkm5xNt6bjZuEncDURdN
	 Vzs5OwFWraIryo+phKl3a0Tr3c4EKk/tQ8LW76m/GbRXd5lezI+lrA+OKZksZDuSDy
	 Xmfnbo1VT1ff4ut+TCdyzZ9BJe8IquzD3LgtI1lz/MPbJ9kBfkNRZs9FBbrswOzTg6
	 UTnAx5V+e1/jzpmbjrz6JoVrV2QooA9FJVxws6HKesIg3lclKoZXcUrilEQlRO/+8C
	 RislntZyN+45esINQYlaTUv1SXQZIJDbSGKv3WJTJ+rnPM2/8XOrc8lKZwnHBdBzV7
	 yhO8TKPghuO3w==
Date: Fri, 11 Dec 2026 11:21:59 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>, 
	Robert Foss <rfoss@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>, Suresh Vankadara <svankada@qti.qualcomm.com>, 
	Vikram Sharma <vikram.sharma@oss.qualcomm.com>, linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-phy@lists.infradead.org, linux-media@vger.kernel.org, 
	Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>, Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
	Wolfram Sang <wsa+renesas@sang-engineering.com>
Subject: Re: [PATCH v6 0/3] Add Qualcomm Hawi I2C CCI and Hawi/Maili CSI-2
 PHY support
Message-ID: <axvOb62fyCDvyDDK@zenone.zhora.eu>
References: <20261127-hawi-maili-camss-v6-0-0f4844eb63b3@oss.qualcomm.com>
 <axsfJb5rWPxZR3gG@zenone.zhora.eu>
 <4613a89a-82d1-4616-928c-018525536d68@oss.qualcomm.com>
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
In-Reply-To: <4613a89a-82d1-4616-928c-018525536d68@oss.qualcomm.com>

Hi Nihal,

On Fri, Dec 11, 2026 at 10:54:58AM +0530, Nihal Kumar Gupta wrote:
> On 11-12-2026 03:23, Andi Shyti wrote:
> >> Hangxiang Ma (2):
> >>       dt-bindings: i2c: qcom,i2c-cci: Add Hawi compatible
> >>       phy: qcom-mipi-csi2: Add Hawi support
> >>
> >> Nihal Kumar Gupta (1):
> >>       dt-bindings: phy: qcom,x1e80100-csi2-phy: Add Hawi and Maili compatibles
> > I'm sorry for the very late reply. May I please ask you to rebase
> > this series on top of the latest i2c/i2c.
> 
> Patch 1: the I2C patch, applies cleanly on the latest i2c/i2c branch.
> 
> The other two PHY patches conflict because they were rebased on linux-next,
> which includes the KNP PHY patches.
> 
> Would it be easier for you to pick patch 1 from the existing series, or
> should I resend only patch 1 rebased on i2c/i2c?

please send everything together, so that we keep them grouped.

Thanks,
Andi
