Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9BF0606A31D
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 07:22:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=5pawC26J;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lG8kI6pP
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C6F34812EF;
	Thu, 17 Dec 2026 07:22:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id goEo8M9zup8d; Thu, 17 Dec 2026 07:22:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E2F7D81947
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797492173;
	b=Kf7o6Cgb1uQxpTETA+xeGKPDUoIPBZs967LGQgsM1ZPD6nGFPx0b+/FRkY0ogYdhuqZ8
	 fNYpacnt/QrGAdaeSOGhdIu2RGYrC1D5qppMO9443o0SfPPLjVqBydVeBcFqYMpFYkvk4
	 +vBwLdGYdt6aJS8OnWdw+4rEv5jRfkoLqNMniKnKH55BOvPYqQvz7rnQ3x5Y8exF3F+Im
	 N8c5yneZ3WJ7xFz569lV58xE2y5UXYrzfCTpl0kQXM6u6DHdqVB6pAVuTg3bbMgK04ED/
	 MorjJsfIYoP0VRAcolY7N9OJlUJ7wCzf6jLwwFkolv2BkY5w+o6SM1Mc1nNYLIBAgXg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797492173;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=061dWPIoB9Srzb1o41Txh3UMO4JPioXu/PVY0HF2pAA=;
	b=USONvtFUP0PFuiN9ZJjeuZlWxlIx01b4i+UqdaGEzvX774+kIObaS/Wie96o0ChZ7gD0
	 mNzuJbR1ZBAwSGXcAqPSLeiiqdgrrCvvBFjUj2ofblICb3e1VQyYh/Dak5UT13jpcQdYT
	 ujs+Rk8lBFBuNJ2G/ZdEcoE8Ov2KagC94k63kuiHf3ho10maHcNL3kS6Dw9p0gOHWx7Dk
	 uRpO+HD/cOHG2MXIwOEzsun1knQ2ytoUU7pE/ObRM7VsX76elKzM9jZuewyDInNiVp588
	 JRzvnUb3TSoshREpxvAOG/Jjjy9fhrmf9RRM0EVjJ0UgU5WVYNW8XzaNZIInievJUPA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lG8kI6pP;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797492172;
	bh=061dWPIoB9Srzb1o41Txh3UMO4JPioXu/PVY0HF2pAA=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=5pawC26J57x1LpwjnoB4i2Uqj5h4+TAZHxPrGw/bB7LDk587xwhtlstktuELavIMy
	 lrFGWudRLnb/8vuECY8/rEgQFczC9neUqn7/VB/l8XWPvon4NgZXP6rS5efMetgyDL
	 XaOU4LIJvuY1Rn/L2ja226NRONFSgc0q/Z4KQgvlriU1sWkPmxeqc/2TAUDEBGrgFT
	 IA3MhUV8T7qIw329/rWMuO8252pizLardY1UFPaKi8j7Zck28SKggEdxR8OLlu/l/z
	 HJJvVaBEx7wTMv2sJyog7lQEq6UfYGbFZoOigA/SCbFuLOQlOlybnZvN8/Jg9nUe4y
	 PjBCiWQKh4KbQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E2F7D81947;
	Thu, 17 Dec 2026 07:22:52 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 7FF71105
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 07:22:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7156381947
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 07:22:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oioevnygkTw8 for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 07:22:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8E971812EF
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=lG8kI6pP
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8E971812EF
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 07:22:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A843043C42;
 Thu, 17 Dec 2026 07:22:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A89F1F00936;
 Thu, 17 Dec 2026 07:22:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797492169;
 bh=061dWPIoB9Srzb1o41Txh3UMO4JPioXu/PVY0HF2pAA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=lG8kI6pPjnHi8ZD72gWVUe/y6ETo/5AN/KoK8SBiwPppadua1TyR6wDDYG4DdZJEo
 CV/Vpz7JlnL+4G/uwXyecrSGyM7Xt/NeiiePkUWKeSPMA5J7Ca0LfpKMf2ZoL1T8JT
 +YSpiEzHZKJUbcoC7gjt5AMbexedAyMBpyxXn9nlB3siyJqsZSt/wUK+UjXM2K72Kd
 HY+Fxs/Gb/DaIhnwFY/m4Skf7PGVgiBY4q8ipp1+5q09PN28wwoyGlm17dugo03uel
 B/TSOI9HvHfD/XveTiKbWXb1v5WcmAggPY50ZfviCxqnca8WsWXWEhH4Z3cASvLJLh
 Bbhxl7TlvUkKQ==
Message-ID: <sashiko-outbox-274676@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next v5 2/4] e1000: use phylink for a CE4100 fixed link
To: "Joseph Telaak" <joseph@telaak.dev>
Cc: intel-wired-lan@lists.osuosl.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-e1000-phylink-v5-2-61d881e9e2c7@telaak.dev>
References: <20261216-e1000-phylink-v5-0-61d881e9e2c7@telaak.dev>
 <20261216-e1000-phylink-v5-2-61d881e9e2c7@telaak.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 07:22:48 +0000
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
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] e1000: of_phy_is_fixed_link() matches managed DT nodes in
  e1000_phylink_init()
- [Low] e1000: hardcoded 1000FD link in e1000_phylink_init() breaks
  pre-open WoL
--

commit eb08697b69ade4e59bfff7276094c72319cd453d
Author: Joseph Telaak <joseph@telaak.dev>

e1000: use phylink for a CE4100 fixed link

This commit adds phylink support for CE4100 adapters whose device tree
node describes a fixed link over RGMII, routing link management, ethtool
callbacks, and MII ioctls through phylink while keeping the existing PHY
path when no fixed link is present.

> diff --git a/drivers/net/ethernet/intel/e1000/e1000_main.c b/drivers/net/=
ethernet/intel/e1000/e1000_main.c
> index a52fff0259a17..7519e56362023 100644
> --- a/drivers/net/ethernet/intel/e1000/e1000_main.c
> +++ b/drivers/net/ethernet/intel/e1000/e1000_main.c

[ ... ]

> @@ -901,6 +943,130 @@ static int e1000_init_hw_struct(struct e1000_adapte=
r *adapter,

[ ... ]

> +static int e1000_phylink_init(struct e1000_adapter *adapter)
> +{
> +	struct device_node *np =3D adapter->pdev->dev.of_node;
> +	struct phylink_config *config =3D &adapter->phylink_config;
> +	struct e1000_hw *hw =3D &adapter->hw;
> +	phy_interface_t interface;
> +	struct phylink *phylink;
> +
> +	if (!np || !of_phy_is_fixed_link(np))
> +		return 0;

[Severity: Low]
Can of_phy_is_fixed_link() match a node that has no fixed-link?

of_phy_is_fixed_link() also returns true for any "managed" property other
than "auto".  With an RGMII phy-mode and managed =3D "in-band-status",
phylink_create() succeeds in MLO_AN_INBAND mode and disables e1000's PHY
path, while phylink_mac_pcs_get_state() forces the link down with no PCS.

[ ... ]

> +	phylink =3D phylink_create(config, of_fwnode_handle(np), interface,
> +				 &e1000_phylink_mac_ops);
> +	if (IS_ERR(phylink))
> +		return PTR_ERR(phylink);
> +
> +	adapter->phylink =3D phylink;
> +	hw->forced_speed =3D SPEED_1000;
> +	hw->forced_full_duplex =3D true;

[Severity: Low]
Does hardcoding 1000Mbps full duplex here break Wake-on-LAN before the
interface is first opened on a slower or half-duplex fixed link?

e1000_probe() immediately calls e1000_reset() -> e1000_setup_forced_link()
with these values, and e1000_mac_link_up() does not update them until
e1000_open().

If WoL is enabled from EEPROM or ethtool and the system suspends before
the first open, __e1000_shutdown() enables RX and wake filters with the
MAC still forced to 1000FD, so wake frames cannot be received on a 10Mbps,
100Mbps, or half-duplex link.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-e1000-phyl=
ink-v5-0-61d881e9e2c7@telaak.dev?part=3D2
