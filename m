Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63B1A606A334
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 00:23:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=N7gJXue+;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UOIKOHQq
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 37581406A3;
	Wed,  9 Dec 2026 00:23:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bYyT3ipKsqKA; Wed,  9 Dec 2026 00:23:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E8CF3405AA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796775838;
	b=pLEagP45E7fqYTbQ+bHpPrAe/OGwzystsL6BpzK31Pa0xqf8RvFHMpYVEo29JLYfzCHV
	 f8MR7RDrbq0+AHkApMbEp7/XMMaDLY8oaYm3IwAin/UMK+2HY+DfbYJpKQfXyGawe4cfa
	 yX7Bdtx5bYwohBP86lO42zIapmE8Ovfll6UY3tS5O97sUh8tgxgN2ky7ZMcmY0BPlIqIM
	 S3nQOxh2LTbCmM9jvnZNzLCEaZ5CGrssRFYA3kMwF1saK8mm5MmUnjWS72quinqHmaleD
	 i0c2AaNAV0bGR6H8fmhhNoVvj1wVGVU0YUtE0xenrOx4sod6PHPs2tRIL+wJZFIaH8A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796775838;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=74957FKArffAzzxtwUiT/gAlHPpZf+O/+Sg6jWOb/8g=;
	b=iwEg6L4Eu7HHlwoshRBhrp80xN6aTqNuHCtJ07g9ocDc1O8fSjd+r/j1+rBPP7cnnXaU
	 TASuOrTNAQDSODaOVCE7KVkxD0/cIzxkdH3Sxjs+jWPsNFzcuen5L9VakUFITm5pyg/mi
	 BnGohtlF4D1zVhvBKaq3qrRHX3icqutyxhK7auMaVLvHAaF43F9CHm1USAbxWUyDt5s1E
	 rrofqPzIhqR5+D1mKXNtZoa48eOBJz1aah3F+J6XmB9oVsZd+8GvYowl1rxNyiEd6Byw3
	 XpPPAmR5Khrkf0AH7xSR2y8665gQj4zsHTcTSQZl6PTywlbSYOkKjhYMgBqS/YMXA/w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796775838;
	bh=74957FKArffAzzxtwUiT/gAlHPpZf+O/+Sg6jWOb/8g=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=N7gJXue+4+kRKgaWQUxoW6zp36TmrelEDneL+aB6f5eBX6PgR+AXAMDwE0JF472V6
	 iiKuo9GUu3+G0YdQQTTzrBWDiy+6u31SM1q71C3/katZ3+iNM8iiuqILHh5a1UlGZJ
	 Dwri9hY5ZUj56HFSsCGlijchoOQ5rHGMTndMnVN8J1v9DdgzF4Yz32pbHg+Wgw5Cz5
	 w8UwweiROu/KB5Xd2QBz4fHc7v5ZIHQOhCmPpULaCYwGt1wcBnKF9Cm2dzhIN9g3TR
	 zPFxSOGh6mHz+ma+TGk9TloP16U+xYyO16lEqtWktq+ibfbivNNM2DycWJvvpKUPCz
	 Ss4BxgFrKvTew==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E8CF3405AA;
	Wed,  9 Dec 2026 00:23:57 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 64AA5317
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 00:23:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4A1DB60AED
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 00:23:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F8_Ayj0Yv90Q for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 00:23:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 335F160AE3
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=UOIKOHQq
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 335F160AE3
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 00:23:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C129845683;
 Wed,  9 Dec 2026 00:23:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7583B1F00936;
 Wed,  9 Dec 2026 00:23:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796775833;
 bh=74957FKArffAzzxtwUiT/gAlHPpZf+O/+Sg6jWOb/8g=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=UOIKOHQqiuQsx2YYI5XETcnEmY/2gksX9TbQtAFKev7dn+FfaJVTTxpe2RnOaRmPG
 g5m9oo9pyH+xHLvS3ZySw+vZhdlurGnMNDsvZpYAI5JGbD1TncLQYFsE2xZp0rP2TK
 GHsQLHaqYCmXhQ72FYAfheM/IXTPf7YdHRHUrCFjDcsW3CMY12TmBSj5m39tcPszAF
 nGDl6DZw1nSuMUnqRdoe3gN98Qpc8+NrIsAkL5juj5Jtgx+ZupvfB9oYv/6MSIzRXy
 bH72dgZANsOr2VX7Hfl4JTaczOr5NH5G3jeO8IzH6zd4eLXxhBhI24EzPNhKe6owHU
 FVNEEEjHf6v2g==
Message-ID: <sashiko-outbox-257710@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next v3 3/4] e1000: attach a CE4100 PHY through phylink
To: "Joseph Telaak" <joseph@telaak.dev>
Cc: intel-wired-lan@lists.osuosl.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-e1000-phylink-v3-3-c9976c2047b7@telaak.dev>
References: <20261207-e1000-phylink-v3-0-c9976c2047b7@telaak.dev>
 <20261207-e1000-phylink-v3-3-c9976c2047b7@telaak.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 00:23:53 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] e1000: e1000_probe() leaves netdev->ethtool->wol_enabled
  uninitialized
- [Medium] e1000: e1000_mdio_register() rejects valid DT mdio nodes
  without phylink
- [Low] e1000: unchecked phy_init_hw() error return in e1000_resume()
--

commit 44a770d2e8430ebd8bc241d8f9cd2cb28c8c2792
Author: Joseph Telaak <joseph@telaak.dev>

e1000: attach a CE4100 PHY through phylink

This commit registers the CE4100 MDIO bus from an "mdio" device-tree child
node, connects device-tree PHYs through phylink when phy-handle is present,
and reinitializes the PHY hardware during resume.

> diff --git a/drivers/net/ethernet/intel/e1000/e1000_main.c b/drivers/net/=
ethernet/intel/e1000/e1000_main.c
> index fed2c0738a934..7a23cc77e2302 100644
> --- a/drivers/net/ethernet/intel/e1000/e1000_main.c
> +++ b/drivers/net/ethernet/intel/e1000/e1000_main.c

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
still reject an available mdio child node when neither phy-handle nor
fixed-link is present?

Commit "dt-bindings: net: add the Intel CE4100 GbE" allows an mdio child
without either property (for instance when the bus serves a switch or a
PHY connected to another MAC), yet returning -EINVAL here aborts
e1000_probe() for both the MDIO bus and the Ethernet controller.  Can
CE4100 MDIO accesses coordinate with e1000_phy_lock instead of tying bus
registration to phylink?

[ ... ]

> @@ -1352,6 +1428,10 @@ static int e1000_probe(struct pci_dev *pdev, const=
 struct pci_device_id *ent)
>  		err =3D e1000_phylink_init(adapter);
>  		if (err)
>  			goto err_phylink;
> +
> +		err =3D e1000_mdio_register(adapter);
> +		if (err)
> +			goto err_phylink;
>  	}

[Severity: Medium]
Does e1000_probe() need to initialize netdev->ethtool->wol_enabled from
adapter->wol?

Just above this block, e1000_probe() sets adapter->wol from EEPROM while
netdev->ethtool->wol_enabled stays false.  On suspend, __e1000_shutdown()
-> phylink_suspend() -> phy_suspend() checks wol_enabled to keep the PHY
up for MAC WoL, so it powers the PHY down and drops the link instead.

Because e1000_get_wol() already reports WAKE_MAGIC from adapter->wol,
running ethtool to enable WAKE_MAGIC hits the no-change early return
without setting wol_enabled.  Initializing netdev->ethtool->wol_enabled =3D
!!adapter->wol in e1000_probe() would keep phylib in sync.

[ ... ]

> @@ -5416,8 +5509,12 @@ static int e1000_resume(struct device *dev)
> =20
>  	if (netif_running(netdev)) {
>  		e1000_up(adapter);
> -		if (adapter->phylink)
> +		if (adapter->phylink) {
> +			/* phylib leaves the PHY's setup to us on resume */
> +			if (netdev->phydev)
> +				phy_init_hw(netdev->phydev);
>  			phylink_resume(adapter->phylink);
> +		}
>  	}
>  	rtnl_unlock();

[Severity: Low]
Should the return value of phy_init_hw() be checked here?

With mac_managed_pm set, phylib relies on e1000_resume() to reinitialize
the PHY, and neither phy_init_hw() nor the CE4100 MDIO ops log errors.
If an MDIO or config_init() failure leaves the PHY unconfigured (such as
missing RGMII delays), resume silently calls phylink_resume() and returns 0.

[1] https://lore.kernel.org/r/80f76cd1-5fac-4809-8ab9-c6ccbce647fd@bootlin.=
com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-e1000-phyl=
ink-v3-0-c9976c2047b7@telaak.dev?part=3D3
