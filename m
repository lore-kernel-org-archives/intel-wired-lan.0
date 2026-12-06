Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 963F8606A321
	for <intel-wired-lan@archiver.kernel.org>; Sun,  6 Dec 2026 17:53:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=h85ihpf5;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=bABqEXFg
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6C97F809E7;
	Sun,  6 Dec 2026 17:53:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8-w9CrvCmeDE; Sun,  6 Dec 2026 17:53:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 78ACE80A56
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796579588;
	b=mQDoqRLEz8KbxOk7yHdzNS6+X6R50IFLV6lAYn2h7COSpnY2B8i8O1Z3uCsxjIRKiglt
	 1rf6/MHMdG4VsNFyndryUZz7ntk6fweaay6pIZKnLM3TSJCem/sECQn6AfpPCKFZAdYIb
	 lq86JtbesBVj9p8Jw1mWXKmGswPzZWpYmrPJcRQMAFetwVNhKrxVL6Rdp6D0yH5qImD3c
	 jM9URNp5G1hufY2SO+3Ns/W50F5YWUMIDwY1zgZv7qPBxoO6yS01gOJ1VlFbZfyywZ5oI
	 nANQuu7C5l/yrqgol6SGUoZZNl7yU2Tqi7N1YULFT+HiP0FE54rlw3lpA+A4RQKAspA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796579588;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Last-TLS-Session-Version:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=KrdUnYQ1T/luveCgy1wXi6oJlBZg3ZkYYtTOAUBOlKk=;
	b=Y2DMpgkULnhUIxzmEdG+rKKW4Xq7z41XdJyij5XBOV8lMr5a1wIbYUok0/3dD+lQMvH5
	 2Zwh3HKkxjAevQPgnKWSIhs+FOAm+pjz7WvRr7EO8Nn/kjnf2d0sSB2aSobYp0Hgz+xHv
	 +0IGWsEkWyqAAZoAFr44UA1wZXEYIiIIAMPhx/M9egMmm2CqrLuG5NlHGhk7/ZCsslT9V
	 l8uB0NBCoUXAan35Y3Kp6XD+3FALgbfWqE2gAuH40OXJMZTUy8LvHx4rXV6hDRn9liq84
	 MaEkuP8HAVgq7PHXKFiT5MrGcQGdDztxYxgY+c7886LNP+CILxNfcSNsB5PdPnWII3A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=bABqEXFg;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796579588;
	bh=KrdUnYQ1T/luveCgy1wXi6oJlBZg3ZkYYtTOAUBOlKk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=h85ihpf5XxlT3hpRIRxRRdhQK76rKfUr29C1LUCdFqTsML68agX8Boigj2Pdk9cpK
	 tfmvwjq0980OmvYUyFsa7koDWZEhudQ8JGPxhxyT9lmDZrPOKkyXtye4LPHe87Fqzx
	 xyQjcEXwW0YS82caA8OPyplM470muJrsapoe5s8IvhAp1pZI1CFjn253CYQ0qCp2OW
	 kwFi8ONLuIhQipXQV4YcE++4sT8KKuUbx2RobNyqrvqDMrmaISZ/m8Lrw8llUTbx9A
	 7geklWXhr/AKkxAPgLJFYi2uS7Vw6KT43cjZKUWeXp2KYBYH6e06lU92XJ41ayQFdO
	 ZECKG9/MobVrg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 78ACE80A56;
	Sun,  6 Dec 2026 17:53:08 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0A55F31F
 for <intel-wired-lan@lists.osuosl.org>; Sun,  6 Dec 2026 17:53:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E440180A48
 for <intel-wired-lan@lists.osuosl.org>; Sun,  6 Dec 2026 17:53:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SmruHl89UhH2 for <intel-wired-lan@lists.osuosl.org>;
 Sun,  6 Dec 2026 17:53:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 131D0809E7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=185.246.84.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=maxime.chevallier@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256
 header.s=dkim header.b=bABqEXFg
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 131D0809E7
 for <intel-wired-lan@lists.osuosl.org>; Sun,  6 Dec 2026 17:53:04 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id B8E081A1958;
 Sun,  6 Dec 2026 17:53:02 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 7C681601DE;
 Sun,  6 Dec 2026 17:53:02 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 5E6E811EA16D8; Sun, 06 Dec 2026 18:52:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796579581; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=KrdUnYQ1T/luveCgy1wXi6oJlBZg3ZkYYtTOAUBOlKk=;
 b=bABqEXFgmOLfdJalvhDDRUVfBj0+pxDwjCB3P2Dy+Gdzr0zZSI3kPVgQuTXHjABnDoi2Pi
 XRRk+SIRPh0jrwZqYevff4y02oG1TuktjnFqpJd0UHPTY/naUMX2bwpum341PU0gCbQ7UW
 9BZIg8ijdeE1mS0OySJwi8CSk2hby2VLXLB6nWZudoSyjXxiF2B/bVqOeZsJ6RFJT9Amia
 elLmpyhh5BOLNd3ezfaqO+RwWaTzfIqSBX2BRAa/AdguxFsS+GECXMt/eOUjiDGTB1STk9
 XUYigkOeExtHrU6H8EbzlwGxGjsb9x4sIwyxMjin5Fp3oUHxirTyLpfJ1zAdkA==
Message-ID: <b93ad035-e3a6-49e6-9878-b0d9d8255ad5@bootlin.com>
Date: Sun, 6 Dec 2026 18:52:55 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-next v2 3/4] e1000: attach a CE4100 PHY through phylink
To: Joseph Telaak <joseph@telaak.dev>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261203-e1000-phylink-v2-0-0a8f80515363@telaak.dev>
 <20261203-e1000-phylink-v2-3-0a8f80515363@telaak.dev>
Content-Language: en-US
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
In-Reply-To: <20261203-e1000-phylink-v2-3-0a8f80515363@telaak.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3
X-BeenThere: intel-wired-lan@osuosl.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Intel Wired Ethernet Linux Kernel Driver Development
 <intel-wired-lan.osuosl.org>
List-Archive: <http://lists.osuosl.org/pipermail/intel-wired-lan/>
List-Post: <mailto:intel-wired-lan@osuosl.org>
List-Help: <mailto:intel-wired-lan-request@osuosl.org?subject=help>
List-Subscribe: <https://lists.osuosl.org/mailman/listinfo/intel-wired-lan>,
 <mailto:intel-wired-lan-request@osuosl.org?subject=subscribe>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 12/3/26 07:13, Joseph Telaak wrote:
> If the device's OF node has a phy-handle, let phylink connect the PHY
> when the interface is opened; the PHY can be on any bus. The MAC adds no
> RGMII delays: phy-mode goes to the PHY as is, and the RTL8211E test
> board runs 1G with rgmii-id.
> 
> If the node has an "mdio" child, register the MAC's MDIO bus with the
> devices it describes, with a fixed-link as well as a phy-handle. phylink
> is set up first, so a deferred probe doesn't register the bus and bind
> its devices on every retry. An mdio child with neither property is
> refused: e1000's own PHY code, which scans the bus for a PHY, would
> drive the bus too. With phylink, e1000's own PHY accesses are refused,
> so the bus lock alone serializes MDIO accesses and they can sleep while
> they wait. The bus is unregistered before the MDIO registers are
> unmapped.
> 
> Without an "mdio" child or a phy-handle, nothing changes.

Minor stuff:

> 
> Signed-off-by: Joseph Telaak <joseph@telaak.dev>
> ---
>  drivers/net/ethernet/intel/e1000/e1000.h      |   1 +
>  drivers/net/ethernet/intel/e1000/e1000_hw.c   |  56 ++++++++++++++
>  drivers/net/ethernet/intel/e1000/e1000_hw.h   |   2 +
>  drivers/net/ethernet/intel/e1000/e1000_main.c | 103 ++++++++++++++++++++++++--
>  4 files changed, 157 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/net/ethernet/intel/e1000/e1000.h b/drivers/net/ethernet/intel/e1000/e1000.h
> index d01944eda1a1..9d98051a80a6 100644
> --- a/drivers/net/ethernet/intel/e1000/e1000.h
> +++ b/drivers/net/ethernet/intel/e1000/e1000.h
> @@ -273,6 +273,7 @@ struct e1000_adapter {
>  
>  	/* structs defined in e1000_hw.h */
>  	struct e1000_hw hw;
> +	struct mii_bus *mii_bus;
>  	struct phylink *phylink;
>  	struct phylink_config phylink_config;
>  	/* phylink's link state vs. MAC resets and TX enable */
> diff --git a/drivers/net/ethernet/intel/e1000/e1000_hw.c b/drivers/net/ethernet/intel/e1000/e1000_hw.c
> index f367b87938f1..3a2a9713e3b2 100644
> --- a/drivers/net/ethernet/intel/e1000/e1000_hw.c
> +++ b/drivers/net/ethernet/intel/e1000/e1000_hw.c
> @@ -6,6 +6,7 @@
>   */
>  
>  #include <linux/bitfield.h>
> +#include <linux/iopoll.h>
>  #include "e1000.h"
>  
>  static s32 e1000_check_downshift(struct e1000_hw *hw);
> @@ -2837,6 +2838,61 @@ static u16 e1000_shift_in_mdi_bits(struct e1000_hw *hw)
>  	return data;
>  }
>  
> +/* The CE4100 MDIO bus is only registered along with phylink, and e1000's
> + * own PHY accesses are refused then: the bus lock serializes these.
> + */
> +static int e1000_ce4100_mdio_cmd(struct e1000_hw *hw, u32 cmd)
> +{
> +	u32 val;
> +
> +	writel(cmd | INTEL_CE_GBE_MDIC_GO, E1000_MDIO_CMD);
> +
> +	return readl_poll_timeout(E1000_MDIO_CMD, val,
> +				  !(val & INTEL_CE_GBE_MDIC_GO), 50, 3200);
> +}
> +
> +/**
> + * e1000_ce4100_mdio_read - read a register of a PHY on the CE4100 MDIO bus
> + * @hw: Struct containing variables accessed by shared code
> + * @addr: PHY address
> + * @reg: register number
> + *
> + * Return: the register value, or a negative error code.
> + */
> +int e1000_ce4100_mdio_read(struct e1000_hw *hw, int addr, int reg)
> +{
> +	int ret;
> +	u32 sts;
> +
> +	ret = e1000_ce4100_mdio_cmd(hw, (reg << E1000_MDIC_REG_SHIFT) |
> +				    (addr << E1000_MDIC_PHY_SHIFT) |
> +				    INTEL_CE_GBE_MDIC_OP_READ);
> +	if (ret)
> +		return ret;
> +
> +	sts = readl(E1000_MDIO_STS);
> +	if (sts & INTEL_CE_GBE_MDIC_READ_ERROR)
> +		return -EIO;
> +
> +	return sts & 0xffff;
> +}
> +
> +/**
> + * e1000_ce4100_mdio_write - write a register of a PHY on the CE4100 MDIO bus
> + * @hw: Struct containing variables accessed by shared code
> + * @addr: PHY address
> + * @reg: register number
> + * @val: value to write
> + *
> + * Return: 0, or a negative error code.
> + */
> +int e1000_ce4100_mdio_write(struct e1000_hw *hw, int addr, int reg, u16 val)
> +{
> +	return e1000_ce4100_mdio_cmd(hw, val | (reg << E1000_MDIC_REG_SHIFT) |
> +				     (addr << E1000_MDIC_PHY_SHIFT) |
> +				     INTEL_CE_GBE_MDIC_OP_WRITE);
> +}
> +
>  /**
>   * e1000_read_phy_reg - read a phy register
>   * @hw: Struct containing variables accessed by shared code
> diff --git a/drivers/net/ethernet/intel/e1000/e1000_hw.h b/drivers/net/ethernet/intel/e1000/e1000_hw.h
> index 31a916be4ec0..74fec6518818 100644
> --- a/drivers/net/ethernet/intel/e1000/e1000_hw.h
> +++ b/drivers/net/ethernet/intel/e1000/e1000_hw.h
> @@ -273,6 +273,8 @@ void e1000_set_media_type(struct e1000_hw *hw);
>  s32 e1000_setup_link(struct e1000_hw *hw);
>  s32 e1000_setup_forced_link(struct e1000_hw *hw);
>  void e1000_set_fc_watermarks(struct e1000_hw *hw);
> +int e1000_ce4100_mdio_read(struct e1000_hw *hw, int addr, int reg);
> +int e1000_ce4100_mdio_write(struct e1000_hw *hw, int addr, int reg, u16 val);
>  s32 e1000_phy_setup_autoneg(struct e1000_hw *hw);
>  void e1000_config_collision_dist(struct e1000_hw *hw);
>  s32 e1000_check_for_link(struct e1000_hw *hw);
> diff --git a/drivers/net/ethernet/intel/e1000/e1000_main.c b/drivers/net/ethernet/intel/e1000/e1000_main.c
> index f07afc451d09..1ac21f2c18b8 100644
> --- a/drivers/net/ethernet/intel/e1000/e1000_main.c
> +++ b/drivers/net/ethernet/intel/e1000/e1000_main.c
> @@ -943,6 +943,80 @@ static int e1000_init_hw_struct(struct e1000_adapter *adapter,
>  	return 0;
>  }
>  
> +static int e1000_mdio_read(struct mii_bus *bus, int addr, int reg)
> +{
> +	return e1000_ce4100_mdio_read(bus->priv, addr, reg);
> +}
> +
> +static int e1000_mdio_write(struct mii_bus *bus, int addr, int reg, u16 val)
> +{
> +	return e1000_ce4100_mdio_write(bus->priv, addr, reg, val);
> +}
> +
> +/**
> + * e1000_mdio_register - register the CE4100 MDIO bus from the device tree
> + * @adapter: board private structure
> + *
> + * If the device's OF node has an "mdio" child, register the MAC's MDIO
> + * bus with the devices it describes, so that their drivers probe. That
> + * takes phylink, set up first: e1000's own PHY code stays off the bus
> + * then. The bus goes before the MAC's registers are unmapped, so it is not
> + * device-managed.
> + *
> + * Return: 0 if there is no bus to register or it is registered, else an
> + * error.
> + */
> +static int e1000_mdio_register(struct e1000_adapter *adapter)
> +{
> +	struct device *dev = &adapter->pdev->dev;
> +	struct device_node *np;
> +	struct mii_bus *bus;
> +	int err;
> +
> +	np = of_get_available_child_by_name(dev->of_node, "mdio");
> +	if (!np)
> +		return 0;
> +
> +	/* Without phylink, e1000's own PHY code would drive the bus too */
> +	if (!adapter->phylink) {
> +		e_dev_err("an mdio node needs a phy-handle or a fixed-link\n");
> +		err = -EINVAL;
> +		goto out;
> +	}
> +
> +	bus = mdiobus_alloc();
> +	if (!bus) {
> +		err = -ENOMEM;
> +		goto out;
> +	}
> +
> +	bus->name = "e1000 CE4100 MDIO";
> +	strscpy(bus->id, pci_name(adapter->pdev), MII_BUS_ID_SIZE);
> +	bus->priv = &adapter->hw;
> +	bus->parent = dev;
> +	bus->read = e1000_mdio_read;
> +	bus->write = e1000_mdio_write;
> +
> +	err = of_mdiobus_register(bus, np);
> +	if (err)
> +		mdiobus_free(bus);
> +	else
> +		adapter->mii_bus = bus;
> +out:
> +	of_node_put(np);
> +	return err;
> +}
> +
> +static void e1000_mdio_unregister(struct e1000_adapter *adapter)
> +{
> +	if (!adapter->mii_bus)
> +		return;
> +
> +	mdiobus_unregister(adapter->mii_bus);
> +	mdiobus_free(adapter->mii_bus);
> +	adapter->mii_bus = NULL;
> +}
> +
>  static struct e1000_adapter *e1000_from_phylink(struct phylink_config *config)
>  {
>  	return netdev_priv(to_net_dev(config->dev));
> @@ -1012,9 +1086,10 @@ static const struct phylink_mac_ops e1000_phylink_mac_ops = {
>   * e1000_phylink_init - hand the link of a CE4100 to phylink
>   * @adapter: board private structure
>   *
> - * If the device's OF node has a fixed-link, let phylink manage the link
> - * and force the MAC to whatever it resolves. Without one, the MAC
> - * manages its PHY itself as before.
> + * If the device's OF node has a fixed-link or a phy-handle, let phylink
> + * manage the link and force the MAC to whatever it resolves. The
> + * phy-handle may point to a PHY on any MDIO bus. Without either property,
> + * the MAC manages its PHY itself as before.
>   *
>   * Return: 0 if phylink is not used or is set up, else an error.
>   */
> @@ -1026,7 +1101,8 @@ static int e1000_phylink_init(struct e1000_adapter *adapter)
>  	phy_interface_t interface;
>  	struct phylink *phylink;
>  
> -	if (!np || !of_phy_is_fixed_link(np))
> +	if (!np || (!of_phy_is_fixed_link(np) &&
> +		    !of_property_present(np, "phy-handle")))
>  		return 0;
>  
>  	if (of_get_phy_mode(np, &interface) ||
> @@ -1352,6 +1428,10 @@ static int e1000_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
>  		err = e1000_phylink_init(adapter);
>  		if (err)
>  			goto err_eeprom;
> +
> +		err = e1000_mdio_register(adapter);
> +		if (err)
> +			goto err_eeprom;
>  	}
>  
>  	/* Auto detect PHY address */
> @@ -1404,6 +1484,7 @@ static int e1000_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
>  err_eeprom:
>  	e1000_phy_hw_reset(hw);
>  	e1000_phylink_destroy(adapter);
> +	e1000_mdio_unregister(adapter);
>  
>  	if (hw->flash_address)
>  		iounmap(hw->flash_address);
> @@ -1453,6 +1534,7 @@ static void e1000_remove(struct pci_dev *pdev)
>  
>  	e1000_phy_hw_reset(hw);
>  	e1000_phylink_destroy(adapter);
> +	e1000_mdio_unregister(adapter);
>  
>  	kfree(adapter->tx_ring);
>  	kfree(adapter->rx_ring);
> @@ -1549,6 +1631,13 @@ int e1000_open(struct net_device *netdev)
>  
>  	netif_carrier_off(netdev);

phylink takes care of managing the carrier state, you should only call that
on the non-phylink path.

The rest looks good,

Maxime

