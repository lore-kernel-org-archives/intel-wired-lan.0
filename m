Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B355606A31D
	for <intel-wired-lan@archiver.kernel.org>; Sat, 12 Dec 2026 01:08:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=P8ZugVrf;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sy+kzVV+
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 42252405A4;
	Sat, 12 Dec 2026 01:08:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LqLLScVya23b; Sat, 12 Dec 2026 01:08:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6632340672
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797037693;
	b=PhLph+ubnXYAMrvrEk5fFgKxYgsSE+O19beL49RxlU0cY1QO9hH5TublnlwU0CtsjJBO
	 uKPnRXLDGt9rRvjzzKYKRB4r4iMFFwAy31jtHeRVMBCHoBdssvhwdQM6Ga/4noDGrgN4o
	 x81epGiNKa1XJtP63q/OQu253kSToQUC0TrJqNKn6WLST2I+dNYRHY4J/tqbvDtM1J+9o
	 qPp3uQMqAjRMAl3QZ6MMxmhCGOHrE7VTbPaU8AEpdQGCAj8QSYvojUOxzRvpHW1Z20/0e
	 JHCmb8I1G099GSElNFKMdNB94b6sJ2Fll8wGZRjsAU2hQk4Ht991ACDwzqpD6mxBveQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797037693;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=vUoZ+OQ++9S6gzn285iyZjlVlBsu0yqc/AkC+Zb4Mt4=;
	b=P7n6IHmaEslcSgxRlBFgfgv1gxDH5bw87qMImSOgR1yQxA7hoXPV0issVZ/gbDAqEbn+
	 u0jcIJlbBqsNpYzLiehSX11eiOiWitY5w4KhNwxCubXU+law24yisleKq2L21hO9cwOAk
	 fqalsldIYZMmljRoXiivWXYSpnmhl2c7dHLEIowQC/YMJZIBwYLO51FiS/1RblZoGjDIY
	 GOv0CKFtrmKVrHH5zOptCB3p3+qiJ5g3jG2rpFofiucB1WZYyFEtdTAyOU7zu6DbIuoyE
	 dLsP+sU6jmlvriGEQIdqZGeU5D6ClSqOWY5xwDPf23fGzgMqJs9DBK5vERAE5UhGnxg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797037693;
	bh=vUoZ+OQ++9S6gzn285iyZjlVlBsu0yqc/AkC+Zb4Mt4=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=P8ZugVrf1Mb9eZd/duT1Ojz4+FWITLX55ZclVM0TcAka7QDMdl2YlcWTLkuRMNKUx
	 uwdsjd8yHLY6yCVtVsdpV7hUhl9DcqVkajvXMxcvXX+cD76EYa+C9pbSHj0cTplCVW
	 jrhy8uzX3moGMSS2s3+JMWkCVXJmfOqhuDhEJCq1CaIZeBcgkK2/kxoAggT6VMt3GD
	 pTAjvZ29+r1GSykYyUb+SpXdT9RieIIWNlxNEEA6zKBeDX1sXDqFClPn8m/YGTi+oy
	 KCZXITVXmWjGj8wLsxTS1CiwITL41VpgJy6g50etIbPW4tjZy6U603wbz/X9ZjAobC
	 +8me6tF+IqKOg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6632340672;
	Sat, 12 Dec 2026 01:08:13 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 7069F762
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 01:08:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 56FAA60675
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 01:08:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oLUiEOU4ttkV for <intel-wired-lan@lists.osuosl.org>;
 Sat, 12 Dec 2026 01:08:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 59F4960612
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=Sy+kzVV+
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 59F4960612
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 01:08:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A622E4031C;
 Sat, 12 Dec 2026 01:08:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51F181F01562;
 Sat, 12 Dec 2026 01:08:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797037689;
 bh=vUoZ+OQ++9S6gzn285iyZjlVlBsu0yqc/AkC+Zb4Mt4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Sy+kzVV+QSQr6217wtwqClmAZVi0yM437EctM3t3czzxZdDKMCwXK5p/z77eYoLhV
 fQM7f9F7XMBDJ0HdegGwWmTuPRFynmT27pd75ZgK1A1CbMRB4rFYfFyc7WkX/mH+Jf
 ZdhyQkonNqp5Zp5NPfNgR1qFD+mk2vSjFqBZXHdUXBXlIfRXTydEKkvGQBzaA+ZTfA
 Bbzj5tNDJVgs2y2Fe78s4kdm02Ze3aTOntwWbyZAwTEY0TPdQn7Ji2T5yeEDAbwS2N
 Ou3E+HyCNRLqG8GnUr8Vr1/voZpPtYiPN+D1Q9bRTSGWgu+39bcTkV+Q/l5gX8osoq
 shnQ6UehMr2Rg==
Message-ID: <sashiko-outbox-264853@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next v4 3/4] e1000: attach a CE4100 PHY through phylink
To: "Joseph Telaak" <joseph@telaak.dev>
Cc: intel-wired-lan@lists.osuosl.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210-e1000-phylink-v4-3-849aa0a0bf52@telaak.dev>
References: <20261210-e1000-phylink-v4-0-849aa0a0bf52@telaak.dev>
 <20261210-e1000-phylink-v4-3-849aa0a0bf52@telaak.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 01:08:08 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] e1000: phy_init_hw() in e1000_resume() races with active
  phy_interrupt()
- [Medium] e1000: e1000_mdio_register() rejects valid DT mdio nodes
  without phylink
--

commit a73457965c6fd2fc805990d472be0ec00b4cbbbb
Author: Joseph Telaak <joseph@telaak.dev>

e1000: attach a CE4100 PHY through phylink

This commit adds phylink phy-handle support and MDIO bus registration for
CE4100 devices, and reinitializes the attached PHY on resume.

> diff --git a/drivers/net/ethernet/intel/e1000/e1000_main.c b/drivers/net/=
ethernet/intel/e1000/e1000_main.c
> index 9151f60e9f8d7..3c4f6a097a1ac 100644
> --- a/drivers/net/ethernet/intel/e1000/e1000_main.c
> +++ b/drivers/net/ethernet/intel/e1000/e1000_main.c

[ ... ]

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
fail probe when an mdio child node is present without phy-handle or
fixed-link?

Documentation/devicetree/bindings/net/intel,ce4100-gbe.yaml permits an
mdio child node without either property (for example when the CE4100 MDIO
controller drives a switch or a PHY wired to another MAC).  Returning
-EINVAL here causes e1000_probe() to abort completely on such device
trees, leaving both the MDIO bus and the MAC unprobed.

Coordinating CE4100 MDIO accesses with the legacy e1000_phy_lock path
would let the driver register the MDIO bus whenever an mdio child node is
present, independent of phylink.

[ ... ]

> @@ -5420,8 +5516,12 @@ static int e1000_resume(struct device *dev)
> =20
>  	if (netif_running(netdev)) {
>  		e1000_up(adapter);
> -		if (adapter->phylink)
> +		if (adapter->phylink) {
> +			/* phylib leaves the PHY's setup to us on resume */
> +			if (netdev->phydev && phy_init_hw(netdev->phydev))
> +				e_dev_warn("PHY setup failed on resume\n");
>  			phylink_resume(adapter->phylink);
> +		}
>  	}
>  	rtnl_unlock();

[Severity: Medium]
Can phy_init_hw(netdev->phydev) race with phy_interrupt() here?

Because e1000_phylink_init() sets config->mac_managed_pm =3D true,
mdio_bus_phy_suspend() returns early without setting phydev->irq_suspended
or calling synchronize_irq().  On suspend, phylink_suspend() -> phy_stop()
leaves phydev->irq unmasked (and with WoL enabled, phy_suspend() returns
-EBUSY, leaving the PHY powered and able to raise interrupts).  On resume,
resume_device_irqs() re-enables phydev->irq before e1000_resume() runs,
and phy_init_hw() runs without phydev->lock or IRQ quiescing:

CPU0 (e1000_resume)               CPU1 (phy_interrupt)
phy_init_hw(phydev)
  soft_reset(phydev)
    assert BMCR_RESET
    phy_poll_reset()
                                  /* irq_suspended =3D=3D 0 */
                                  mutex_lock(&phydev->lock)
                                  handle_interrupt(phydev)  <-- during reset
                                    phy_error()
  config_init() / config_intr()
phylink_resume() -> phy_start()   <-- fails on PHY_ERROR

A concurrent MDIO access during reset can fail and put the PHY into
PHY_ERROR, triggering WARN_ON in phy_error() and preventing
phylink_resume() -> phy_start() from bringing the link back up;
handle_interrupt() can also re-trigger phy_state_machine() to call
phy_suspend() concurrently with config_init() and config_intr().

Quiescing phydev->irq across suspend/resume or disabling it around
phy_init_hw() would serialize the reset and reconfiguration against
phy_interrupt().

[1] https://lore.kernel.org/r/80f76cd1-5fac-4809-8ab9-c6ccbce647fd@bootlin.=
com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-e1000-phyl=
ink-v4-0-849aa0a0bf52@telaak.dev?part=3D3
