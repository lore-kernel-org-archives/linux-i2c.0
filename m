Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797318790;
	b=uSAC09D9rvyXMyGEEeC2K+ru2lnqy3PRTBcDRLFG5KAyGAOxJ6n/0GPWoesI/gweKbeA
	 gWohVROacBhjqjwuLoybjaGFM2FU0L5yXd5sbuQtlUr6WEsJYyZTiRhEiG5NVhUPsid3C
	 ZoQAhVwFE0D6CyfFgl9zI7Jj13HJsfBhc6K7LCbHNacs4PxkQ4JwxUYDxJ2isTMfzQ8Lz
	 T+VfgkIq5ZxPI8mux4si1JTomYTtNEYPlEarUIeyHNmeiOPJce2rIMwNiGZioLUXK1/ha
	 x45kE1DcsoZmTArRW4CM9hNh9k5DvVolDtMlIlcwHYzsJP39Fv/JLh9LqXvchK4suLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318790;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:CC:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=0HDuWdhmqJprknyaXK2zgqQiOlblhXDhnpgNHG24lko=;
	b=WIwCtA2b1/ZEGNaynNGf/p7jRWhTusB4mhDL0OtEmbp5BaFo+z1rPFCy662qaL/PRje/
	 ILjogIluaqVEQYJ+28FlKBgJ/2fCuclyB5ML81KZznXOaiBOqx/c1LhsDZhKfa5BTV1aC
	 Gi46hUvScF9BaOYSts6fjr46H5Lf8rPPAINm50cWCK+0xElf2OHH2ToXUGhYB0HIWMCdF
	 sgcUTQXlYzGvgubuepp7iiH61GqIr1kaoqJi6Z6IUrywkcfid4ZGI7X5A1JkQeL5goma9
	 KVtRBqqCuiKYeua1DjFv8yzPPD3BGLI2JSn/VeWD2+cMKi2OZzTEzcV/DiD77St8LhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=kIxWOMbg;
	arc=none smtp.remote-ip=113.46.200.216
Received: from canpmsgout01.his.huawei.com (canpmsgout01.his.huawei.com [113.46.200.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC62D606A332;
	Tue, 15 Dec 2026 07:13:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC62D606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=kIxWOMbg
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=0HDuWdhmqJprknyaXK2zgqQiOlblhXDhnpgNHG24lko=;
	b=kIxWOMbgZv7GeqDDDma+9TIcB/bd8xNYuqXb77Q6LMMTkm8q7Iazw3pI9K/862B7xS5mAe4rh
	aQqnBXvzpmaOSnx2k5aG8dhr+pmafKtzgDAOw7VG5fcCP8Vo1aqeB/bI9RgKuqWtWfmcAxJPqAU
	BpOnpY0R2hPBv6LhrGk7JnU=
Received: from mail.maildlp.com (unknown [172.19.163.0])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jpSsG6yxgz1T4Fn;
	Tue, 15 Dec 2026 15:11:46 +0800 (CST)
Received: from kwepemo100017.china.huawei.com (unknown [7.202.195.215])
	by mail.maildlp.com (Postfix) with ESMTPS id 3FCDC4058C;
	Tue, 15 Dec 2026 15:13:05 +0800 (CST)
Received: from [10.67.120.228] (10.67.120.228) by
 kwepemo100017.china.huawei.com (7.202.195.215) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 15 Dec 2026 15:13:04 +0800
Message-ID: <98560339-d662-439b-91c6-ca070859c1ca@huawei.com>
Date: Tue, 15 Dec 2026 15:13:03 +0800
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7] i2c: hisi: Add I2C bus recovery support
To: <linuxarm@huawei.com>, <linux-i2c@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <andi.shyti@kernel.org>,
	<liudingyuan@h-partners.com>
CC: <zhanjie9@hisilicon.com>, <prime.zeng@hisilicon.com>,
	<wanghuiqiang@huawei.com>, <xuwei5@huawei.com>, <ouyiyong1@huawei.com>,
	<dengtao44@huawei.com>, <tangbin55@huawei.com>, <mojunjun4@huawei.com>,
	<wuzhanlong@h-partners.com>
References: <20261207034123.494155-1-yubowen8@huawei.com>
From: "yubowen (H)" <yubowen8@huawei.com>
In-Reply-To: <20261207034123.494155-1-yubowen8@huawei.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems100002.china.huawei.com (7.221.188.206) To
 kwepemo100017.china.huawei.com (7.202.195.215)

在 2026/12/7 11:41, Bowen Yu 写道:
> When the I2C bus is stuck due to a slave device holding SDA low
> (e.g. during an incomplete transfer), the master has no way to recover
> the bus through normal operation. Add bus recovery support using the
> subctrl register to manually toggle SCL and generate clock pulses to
> release the bus.
>
> The recovery is performed via a second register resource (sctrl_base)
> that provides direct control over SCL/SDA lines through mux and
> output-enable bits. After recovery, the I2C controller is reset through
> the ACPI _RST method and reconfigured.
>
> Recovery is only registered when the subctrl resource is provided in
> the firmware description, keeping backward compatibility with existing
> platforms.
>
> Signed-off-by: Bowen Yu <yubowen8@huawei.com>
> Reviewed-by: Jie Zhan <zhanjie9@hisilicon.com>
> ---
>
> Changes in v7:
> - In hisi_i2c_unprepare_recovery():
>    add a dev_info() on success and reword the failure message.
>
>   drivers/i2c/busses/i2c-hisi.c | 146 ++++++++++++++++++++++++++++++++++
>   1 file changed, 146 insertions(+)
>
> diff --git a/drivers/i2c/busses/i2c-hisi.c b/drivers/i2c/busses/i2c-hisi.c
> index fca1ca011312..9e0fe0469d57 100644
> --- a/drivers/i2c/busses/i2c-hisi.c
> +++ b/drivers/i2c/busses/i2c-hisi.c
> @@ -5,6 +5,7 @@
>    * Copyright (c) 2021 HiSilicon Technologies Co., Ltd.
>    */
>   
> +#include <linux/acpi.h>
>   #include <linux/bits.h>
>   #include <linux/bitfield.h>
>   #include <linux/clk.h>
> @@ -62,6 +63,8 @@
>   #define HISI_I2C_INT_CLR		0x0048
>   #define HISI_I2C_INT_MASK		0x004C
>   #define HISI_I2C_TRANS_STATE		0x0050
> +#define   HISI_I2C_TRANS_STATE_SDA_LEVEL	BIT(5)
> +#define   HISI_I2C_TRANS_STATE_SCL_LEVEL	BIT(6)
>   #define HISI_I2C_TRANS_ERR		0x0054
>   #define HISI_I2C_VERSION		0x0058
>   
> @@ -86,9 +89,26 @@
>   #define NSEC_TO_CYCLES(ns, clk_rate_khz) \
>   	DIV_ROUND_UP_ULL((clk_rate_khz) * (ns), NSEC_PER_MSEC)
>   
> +/*
> + * SUBCTRL SC_I2C_CTRL register
> + * Set HISI_I2C_CTRL_DAT_CFG_EN and HISI_I2C_CTRL_SCL_CFG_EN to control
> + * I2C pin behavior by subctrl controller; use HISI_I2C_CTRL_DAT_OE and
> + * HISI_I2C_CTRL_CLK_OE to control input or output; use HISI_I2C_CTRL_SDA_OUT
> + * and HISI_I2C_CTRL_SCL_OUT to control output value.
> + */
> +#define HISI_I2C_CTRL_DAT_CFG_EN BIT(5)
> +#define HISI_I2C_CTRL_SCL_CFG_EN BIT(4)
> +#define HISI_I2C_CTRL_DAT_OE BIT(3)
> +#define HISI_I2C_CTRL_CLK_OE BIT(2)
> +#define HISI_I2C_CTRL_SDA_OUT BIT(1)
> +#define HISI_I2C_CTRL_SCL_OUT BIT(0)
> +
> +#define HISI_I2C_RECOVERY_REG_SIZE 4
> +
>   struct hisi_i2c_controller {
>   	struct i2c_adapter adapter;
>   	void __iomem *iobase;
> +	void __iomem *sctrl_addr;
>   	struct device *dev;
>   	struct clk *clk;
>   	int irq;
> @@ -108,8 +128,14 @@ struct hisi_i2c_controller {
>   	struct i2c_timings t;
>   	u32 clk_rate_khz;
>   	u32 spk_len;
> +
> +	/* Bus recovery */
> +	struct i2c_bus_recovery_info rinfo;
> +	acpi_handle acpi_handle;
>   };
>   
> +static void hisi_i2c_configure_bus(struct hisi_i2c_controller *ctlr);
> +
>   static void hisi_i2c_enable_int(struct hisi_i2c_controller *ctlr, u32 mask)
>   {
>   	writel_relaxed(mask, ctlr->iobase + HISI_I2C_INT_MASK);
> @@ -151,6 +177,122 @@ static void hisi_i2c_handle_errors(struct hisi_i2c_controller *ctlr)
>   	}
>   }
>   
> +static int hisi_i2c_recovery_get_scl(struct i2c_adapter *adap)
> +{
> +	struct hisi_i2c_controller *ctlr = i2c_get_adapdata(adap);
> +	u32 reg = readl(ctlr->iobase + HISI_I2C_TRANS_STATE);
> +
> +	return !!(reg & HISI_I2C_TRANS_STATE_SCL_LEVEL);
> +}
> +
> +static int hisi_i2c_recovery_get_sda(struct i2c_adapter *adap)
> +{
> +	struct hisi_i2c_controller *ctlr = i2c_get_adapdata(adap);
> +	u32 reg = readl(ctlr->iobase + HISI_I2C_TRANS_STATE);
> +
> +	return !!(reg & HISI_I2C_TRANS_STATE_SDA_LEVEL);
> +}
> +
> +static void hisi_i2c_recovery_set_scl(struct i2c_adapter *adap, int val)
> +{
> +	struct hisi_i2c_controller *ctlr = i2c_get_adapdata(adap);
> +	u32 reg;
> +
> +	reg = readl(ctlr->sctrl_addr);
> +	if (val)
> +		reg |= HISI_I2C_CTRL_SCL_OUT;
> +	else
> +		reg &= ~HISI_I2C_CTRL_SCL_OUT;
> +	writel(reg, ctlr->sctrl_addr);
> +}
> +
> +static void hisi_i2c_prepare_recovery(struct i2c_adapter *adap)
> +{
> +	struct hisi_i2c_controller *ctlr = i2c_get_adapdata(adap);
> +	u32 reg;
> +
> +	reg = readl(ctlr->sctrl_addr);
> +	reg |= HISI_I2C_CTRL_SCL_CFG_EN | HISI_I2C_CTRL_DAT_CFG_EN |
> +		   HISI_I2C_CTRL_CLK_OE | HISI_I2C_CTRL_SCL_OUT;
> +	reg &= ~HISI_I2C_CTRL_DAT_OE;
> +	writel(reg, ctlr->sctrl_addr);
> +}
> +
> +static void hisi_i2c_unprepare_recovery(struct i2c_adapter *adap)
> +{
> +	struct hisi_i2c_controller *ctlr = i2c_get_adapdata(adap);
> +	u32 reg;
> +
> +	reg = readl(ctlr->sctrl_addr);
> +	reg &= ~(HISI_I2C_CTRL_SCL_CFG_EN | HISI_I2C_CTRL_DAT_CFG_EN);
> +	writel(reg, ctlr->sctrl_addr);
> +
> +	/*
> +	 * Invokes the specific ACPI method "_RST" to trigger a soft reset
> +	 * of the I2C controller to help the I2C controller recover from
> +	 * the abnormal state after the bus recovery process.
> +	 */
> +	if (ctlr->acpi_handle && acpi_has_method(ctlr->acpi_handle, "_RST")) {
> +		acpi_status status;
> +
> +		status = acpi_evaluate_object(ctlr->acpi_handle, "_RST", NULL, NULL);
> +		if (ACPI_FAILURE(status))
> +			dev_err(ctlr->dev, "I2C controller reset failed: %s\n",
> +				acpi_format_exception(status));
> +		else
> +			dev_info(ctlr->dev, "I2C controller reset succeeded\n");
> +	}
> +	hisi_i2c_configure_bus(ctlr);
> +}
> +
> +static int hisi_i2c_get_bus_recovery_res(struct hisi_i2c_controller *ctlr,
> +					 struct platform_device *pdev)
> +{
> +	struct resource *res;
> +	int ret;
> +
> +	res = platform_get_resource(pdev, IORESOURCE_MEM, 1);
> +
> +	if (!res || resource_size(res) != HISI_I2C_RECOVERY_REG_SIZE)
> +		return -ENODEV;
> +
> +	ctlr->sctrl_addr = devm_ioremap_resource(&pdev->dev, res);
> +	if (IS_ERR(ctlr->sctrl_addr)) {
> +		ret = PTR_ERR(ctlr->sctrl_addr);
> +		ctlr->sctrl_addr = NULL;
> +		return ret;
> +	}
> +
> +	return 0;
> +}
> +
> +static int hisi_i2c_recovery_init(struct hisi_i2c_controller *ctlr)
> +{
> +	struct platform_device *pdev = to_platform_device(ctlr->dev);
> +	struct i2c_adapter *adapter = &ctlr->adapter;
> +	int ret;
> +
> +	if (acpi_disabled)
> +		return -ENODEV;
> +
> +	ret = hisi_i2c_get_bus_recovery_res(ctlr, pdev);
> +	if (ret)
> +		return ret;
> +
> +	ctlr->rinfo = (struct i2c_bus_recovery_info) {
> +		.get_scl = hisi_i2c_recovery_get_scl,
> +		.get_sda = hisi_i2c_recovery_get_sda,
> +		.set_scl = hisi_i2c_recovery_set_scl,
> +		.prepare_recovery = hisi_i2c_prepare_recovery,
> +		.unprepare_recovery = hisi_i2c_unprepare_recovery,
> +		.recover_bus = i2c_generic_scl_recovery,
> +	};
> +	adapter->bus_recovery_info = &ctlr->rinfo;
> +	ctlr->acpi_handle = ACPI_HANDLE(ctlr->dev);
> +
> +	return 0;
> +}
> +
>   static int hisi_i2c_start_xfer(struct hisi_i2c_controller *ctlr)
>   {
>   	struct i2c_msg *msg = ctlr->msgs;
> @@ -496,6 +638,10 @@ static int hisi_i2c_probe(struct platform_device *pdev)
>   
>   	hisi_i2c_configure_bus(ctlr);
>   
> +	ret = hisi_i2c_recovery_init(ctlr);
> +	if (ret)
> +		dev_dbg(ctlr->dev, "I2C bus recovery not available\n");
> +
>   	adapter = &ctlr->adapter;
>   	snprintf(adapter->name, sizeof(adapter->name),
>   		 "HiSilicon I2C Controller %s", dev_name(dev));
Quick ping on this.
