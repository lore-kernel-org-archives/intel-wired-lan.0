Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B568606A31D
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 07:22:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=9QWqlZxA;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dOWZmbmA
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0E80A81947;
	Thu, 17 Dec 2026 07:22:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JtGwDw6HKPX3; Thu, 17 Dec 2026 07:22:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2991481E84
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797492174;
	b=LhAM5fxT9QxOyrdW+RusGKpNZbi1J9FJ+Es+iUsG8UibSeEhfoNxFbzVKetHA+ZUx/wr
	 iXQ5LUSo4snriBnO/TdaEB4i6Zap5Q1r2CQCkYj3Q0owHXOCUuNwsHgg6SDU4ZT1Y1uwh
	 HG7I/rMdsTGiHbHdaxshVPNj996QYYlZQuGVqVk6CP0Cu9DOtuoG2b/R4wJjxco2hH6NS
	 NFTNfiPT0AnMakNfGkg6pvVzDi+Nzd2ICXwWADbYz5YAAMrTFMdyfttJcFzz4MsypEw6A
	 /bSMQdI7EF408myHc5EsuRsE5cxzJNy6Qs3QTNZngGHgB+HQuDmGZ6COMHclHDeLB4w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797492174;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=RViyiG8LgEHhRrcSASESOKNZb54XmbrdqEeNT0UC2iA=;
	b=KipRf0rhWOlbA9AQeA6GVqZr7BGU50/m2EDMkqwLzwOdJGo3TIXpGl0lxShqj4Vut4aK
	 i9cdE6rkU0eBwzlYhPxAGOg7a7fcx2u7zUfY+xj5K5BHnXAIxsz4rZuHY/eM0kOo3iWtS
	 CTVgDcvw2mdzpQx7KWr85GZeVr4dVMSb/HBChTI1HgOublP/sM0gqth3+U/R0Wqft2tlO
	 SfSlxZMbrQt/MmtgpAvN8BfJngzN7g3AvMq6FkoC8nAn8UMz+GoR390gxTuxdeNOqoB1b
	 EHwikVVyAPohpCtS6UHNdTJTtm1IHWs8/A6TTCAQF7pM/CfNkKKbICB0O2sDyvZR4nw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797492174;
	bh=RViyiG8LgEHhRrcSASESOKNZb54XmbrdqEeNT0UC2iA=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=9QWqlZxAw8pmVUj5+yAlegZcJeKymFcTRLG/WevuHR8B7Y4cR3njEXuAMzi5Cm1KU
	 X7qn0IAhqm16UNn2g5ffZ9zEHjArFYz/DPDc6JqqqbYxOtoCv2TISyuGYaMoV/krZF
	 vZOUpia4GXiGWjApH2xi49R8i2vAn5Dx84JQ1/jeAB2zQIlRY/2rpFT6+1w2NY5FwO
	 hZROpXNgbs6XTO8d3c2KJo70w59b0Oocsq/YwIRA9kh1+oLQ6G/q0t9xud4J6JBvIB
	 oicGZLAXmxisuBmch3MZbi2OYgkktzA0qDLQ+PhnHmySNSifGiH6kxSz6Znpg73l8x
	 hbWKeYC5JEuaQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2991481E84;
	Thu, 17 Dec 2026 07:22:54 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 5B9BA25C
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 07:22:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 426A8606B1
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 07:22:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5eLqAspfU_6j for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 07:22:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2B6C6605FA
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=dOWZmbmA
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2B6C6605FA
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 07:22:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 83821611AA;
 Thu, 17 Dec 2026 07:22:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0ACEB1F01564;
 Thu, 17 Dec 2026 07:22:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797492170;
 bh=RViyiG8LgEHhRrcSASESOKNZb54XmbrdqEeNT0UC2iA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=dOWZmbmAPrnFgb/laeWeU9Uo+iT9f6C25GMJL9KofdoOPpxzwmElM8jomO3BzQDUo
 5EN7ZDDsGjl0xRDZjwraZ0in2Ad2OeF8eiuSf60obNKZ3HSoTc816hkI536YX9r8ak
 6ItSUY1KjoYY3jm9Xo8m5WkWij+UeWHb40UqS2IrKpAB60mMiQtSIXpiok65jTr+bU
 hgsr4Z/UOVuEpAEDS7WqDm8pLT5Lw6GMk3Zk1tyA2wUSy0sOA1B+Fk2A8NfB+WHXqX
 +oadz/hD+Bu/J9C0bIjGyyUR8jCgJVDy1WQyVbTNetESt7JYhIdFev/KoR9U+4Uh5m
 EPenZJAUDbrjg==
Message-ID: <sashiko-outbox-274677@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next v5 3/4] e1000: attach a CE4100 PHY through phylink
To: "Joseph Telaak" <joseph@telaak.dev>
Cc: intel-wired-lan@lists.osuosl.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-e1000-phylink-v5-3-61d881e9e2c7@telaak.dev>
References: <20261216-e1000-phylink-v5-0-61d881e9e2c7@telaak.dev>
 <20261216-e1000-phylink-v5-3-61d881e9e2c7@telaak.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 07:22:49 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] e1000: self-deadlock holding phydev->lock around phy_init_hw()
  on resume
- [Medium] e1000: unquiesced PHY IRQ races with resume, shutdown, and
  PCI error recovery
- [Medium] e1000: e1000_mdio_register() rejects valid DT mdio nodes
  without phylink
--

commit 8db3d852cde31eb3663825c0c04efd31a1a301e5
Author: Joseph Telaak <joseph@telaak.dev>

e1000: attach a CE4100 PHY through phylink

This commit connects a CE4100 PHY through phylink when the device tree
node has a phy-handle, registers the CE4100 MDIO bus when an mdio child
node is present, and re-initializes the PHY on resume.

> diff --git a/drivers/net/ethernet/intel/e1000/e1000_main.c b/drivers/net/=
ethernet/intel/e1000/e1000_main.c
> index 7519e56362023..e593a3a7ff7f7 100644
> --- a/drivers/net/ethernet/intel/e1000/e1000_main.c
> +++ b/drivers/net/ethernet/intel/e1000/e1000_main.c
> @@ -943,6 +943,80 @@ static int e1000_init_hw_struct(struct e1000_adapter=
 *adapter,

[ ... ]

> +static int e1000_mdio_register(struct e1000_adapter *adapter)
> +{
> +	struct device *dev =3D &adapter->pdev->dev;
> +	struct device_node *np;
> +	struct mii_bus *bus;
> +	int err;
> +
> +	np =3D of_get_available_child_by_name(dev->of_node, "mdio");
> +	if (!np)
> +		return 0;
> +
> +	/* Without phylink, e1000's own PHY code would drive the bus too */
> +	if (!adapter->phylink) {
> +		e_dev_err("an mdio node needs a phy-handle or a fixed-link\n");
> +		err =3D -EINVAL;
> +		goto out;
> +	}

[Severity: Medium]
As reported by Maxime Chevallier on v1 [1], should e1000_mdio_register()
reject an available mdio child node when neither phy-handle nor
fixed-link is present?

Documentation/devicetree/bindings/net/intel,ce4100-gbe.yaml allows an
mdio child node without either property (for instance, when the CE4100
MDIO controller serves a switch or a PHY connected to another MAC, or
when the MAC uses legacy RMII handling).  Returning -EINVAL here aborts
e1000_probe(), leaving both the MDIO bus and the Ethernet controller
unprobed.

[ ... ]

> @@ -5420,8 +5516,20 @@ static int e1000_resume(struct device *dev)
> =20
>  	if (netif_running(netdev)) {
>  		e1000_up(adapter);
> -		if (adapter->phylink)
> +		if (adapter->phylink) {
> +			struct phy_device *phydev =3D netdev->phydev;
> +
> +			/* phylib leaves the PHY's setup to us on resume; the
> +			 * lock keeps its IRQ handler and state machine out
> +			 */
> +			if (phydev) {
> +				mutex_lock(&phydev->lock);
> +				if (phy_init_hw(phydev))
> +					e_dev_warn("PHY setup failed on resume\n");
> +				mutex_unlock(&phydev->lock);
> +			}

[Severity: High]
Can holding phydev->lock around phy_init_hw() self-deadlock on resume?

phy_init_hw() calls phydev->drv->config_init(), which is expected to run
without phydev->lock held.  RGMII PHY drivers such as Microsemi VSC85xx
acquire phydev->lock inside config_init():

  e1000_resume()
    rtnl_lock()
    mutex_lock(&phydev->lock)
    phy_init_hw()
      vsc85xx_config_init()
        vsc85xx_mac_if_set()
          mutex_lock(&phydev->lock)  <-- self-deadlock

Since e1000_resume() holds rtnl_lock(), this hangs system resume and
wedges RTNL across the networking stack.

>  			phylink_resume(adapter->phylink);
> +		}
>  	}
>  	rtnl_unlock();

[Severity: Medium]
Can an unquiesced PHY interrupt race with e1000_resume() and power down
the PHY after the interface resumes?

Because e1000_phylink_init() sets config->mac_managed_pm =3D true,
mdio_bus_phy_suspend() returns early without setting
phydev->irq_suspended or calling synchronize_irq(phydev->irq).
__e1000_shutdown() calls phylink_suspend() -> phy_stop(), which sets
PHY_HALTED but leaves phydev->irq enabled.  On resume,
resume_device_irqs() runs before e1000_resume():

CPU0 (resume)                     CPU1 (PHY IRQ / kworker)
dpm_resume_noirq()
  resume_device_irqs()
                                  phy_interrupt()
                                    handle_interrupt()
                                      phy_trigger_machine()
                                  phy_state_machine()
                                    mutex_lock(&phydev->lock)
                                    _phy_state_machine() /* PHY_HALTED */
                                    mutex_unlock(&phydev->lock)
e1000_resume()
  phy_init_hw()
    soft_reset() /* suspended=3D0 */
  phylink_resume()
    phy_start() /* state=3DPHY_UP */
                                    _phy_state_machine_post_work()
                                      phy_suspend()  <-- powers down PHY

Because _phy_state_machine_post_work() calls phy_suspend() after
releasing phydev->lock, it can set BMCR_PDOWN after the PHY is brought
back up, breaking link recovery.

For the same reason, an unquiesced PHY or shared interrupt can invoke
e1000_mdio_read() or e1000_mdio_write() against BAR 1 MDIO registers
while the PCI device is in PCI_D3hot during e1000_shutdown() or
undergoing PCI error recovery after e1000_io_error_detected().

[1] https://lore.kernel.org/r/80f76cd1-5fac-4809-8ab9-c6ccbce647fd@bootlin.=
com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-e1000-phyl=
ink-v5-0-61d881e9e2c7@telaak.dev?part=3D3
