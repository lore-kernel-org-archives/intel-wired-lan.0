Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96209606A31D
	for <intel-wired-lan@archiver.kernel.org>; Sat, 12 Dec 2026 01:08:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=ImVQ9/8V;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=je9Bq5oS
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6E88280CDA;
	Sat, 12 Dec 2026 01:08:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8hRNwgV5dkxC; Sat, 12 Dec 2026 01:08:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9B7B380F4D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797037692;
	b=NJhuHB2AuxFBd5bvZLLhVxjBsgeY3auOe3+X9JQKM6AASUvIfQ0XgvrNXMSmZUOH8WB0
	 +AQpUP4gBeXqIazFWiRtjpRcp6VoDzu820nR3PvaBFkADV0SozGPBVQfQhyfcd4LcEyLq
	 754CRNzAG6e3U0LqI4A5VxZcQoJAujFlSXl2pAvplsQwRYk+AwCGW2PFGrou/dx04Y+iQ
	 7fx82CJbTG8X4MojyFuHnJz7nNVseZYwlnWQOuj3W+6Maoe3NQ1BT1macAcozk3A3E+ks
	 XqDJjpLsgJJidJfNQTDqM7B1S3iUFZAtWjGxsn/xIxxG0XdtVozWK4qy9t78kZcsA5g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797037692;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=fzWkFo98axkv6eowJkYc98z/WcNQG0Ge0iviqKkYDKY=;
	b=YMUjrCttkAbh5OeKAqNrAfeKUnL3XcA6wZO49v9Cs50mXW4nSYb9etU6lqypMbccZm7d
	 j4Hoe9zTPMBxS12XBVDiO8mURjmdCTAyJpK65riuiWh1sMFm70JGsnO1hPswGqKx5gN5E
	 v2WwtlJjGZO5iAzeP/UbUVo0eqr251pWcazqOgu77L8ecD9CHZXWOHLcufpmIX/h7Rfmm
	 uAUPNnwO0olZ4z6dHSO6fFwhAa0kVD8y+SeDCvTFwKQp+OjNril8aeNhAVhtn+pD2cMxy
	 UaFAqqCzPXmFRqiSQDRxRaw0V4VIm7nyrPM8G6CO+DWQR5MWsovLzLITtegG9kp6gYA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=je9Bq5oS;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797037692;
	bh=fzWkFo98axkv6eowJkYc98z/WcNQG0Ge0iviqKkYDKY=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=ImVQ9/8VYEFDmCmeQyVSSX/b7lx3K8Po3LkMTZgoXV4fATnaQ1/kbapS2jueOw2PD
	 0A/3bicVUZZtQWkf91jelQKo2KvvPaZchiFEJ92QkMwXgLKWI/tw17PGvmfPQ7TXLt
	 DCvN5+G5HKBUCx1/q9XBtjdnzZ+YXIc5742pGLDay9tWImqcHCdYpYFc5FUfTMms1B
	 IE58NOepZHzEmxHVnm0oB/+tHTtKLymd7F0elvBtMBBWFR7ULgNjgBihUt4Pl+8v49
	 AKTNSgxuimpBuVnuZRIIH40393U3nxRyM6SUSBdTD7Q0PUCIGfmWBNqAg7MyyqLz7b
	 SUixC/mr7X6/g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9B7B380F4D;
	Sat, 12 Dec 2026 01:08:12 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 6EC7F111
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 01:08:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 538DB80F4D
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 01:08:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id f4igf2zow4ZN for <intel-wired-lan@lists.osuosl.org>;
 Sat, 12 Dec 2026 01:08:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 59D5A80CDA
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=je9Bq5oS
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 59D5A80CDA
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 01:08:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id EDBA741943;
 Sat, 12 Dec 2026 01:08:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0CC51F00936;
 Sat, 12 Dec 2026 01:08:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797037688;
 bh=fzWkFo98axkv6eowJkYc98z/WcNQG0Ge0iviqKkYDKY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=je9Bq5oS+qBpDS15IS+h2gThgIgc+Ano6XrPlqP91C4Cgh6xnRS5g8QGIAxiMKhVD
 97MdttFkFHRppEmDmUpSTfhYHldKgBwLZQjxYA8+2KxQqC1YTk1JjXPZW9pHN66FYX
 dKCuva4bYqjgmue/1/p6wHzcTA173lMh+iXxSTegJ7++1dDBae8xCDkCRKH5SlWwb5
 3V25irnh28CrVeZwUEJrCdUOjYAcxRF5Xtky2DKIumhIhTdzkWpihgbri/YvBz7100
 wj1LAzZ2WGzl8/O+VaC0Vc+tnb2n5x8Zc0Lxz+ktUhSrbE+3V2D7c8//cjr/79FNvZ
 conE48DCYC/WQ==
Message-ID: <sashiko-outbox-264852@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next v4 2/4] e1000: use phylink for a CE4100 fixed link
To: "Joseph Telaak" <joseph@telaak.dev>
Cc: intel-wired-lan@lists.osuosl.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210-e1000-phylink-v4-2-849aa0a0bf52@telaak.dev>
References: <20261210-e1000-phylink-v4-0-849aa0a0bf52@telaak.dev>
 <20261210-e1000-phylink-v4-2-849aa0a0bf52@telaak.dev>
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
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] e1000: unmarked NAPI reads of link_speed and tx_timeout_factor
  under phylink
--

commit 2d8ab3639c27f659816719cec110666f1bb3aa00
Author: Joseph Telaak <joseph@telaak.dev>

e1000: use phylink for a CE4100 fixed link

This commit adds phylink support for CE4100 devices with a fixed-link OF
node, routing link state, ethtool link and pause settings, and MII ioctls
through phylink instead of e1000's own PHY code.

> diff --git a/drivers/net/ethernet/intel/e1000/e1000_main.c b/drivers/net/=
ethernet/intel/e1000/e1000_main.c
> index a52fff0259a17..9151f60e9f8d7 100644
> --- a/drivers/net/ethernet/intel/e1000/e1000_main.c
> +++ b/drivers/net/ethernet/intel/e1000/e1000_main.c

[ ... ]

> @@ -901,6 +943,130 @@ static int e1000_init_hw_struct(struct e1000_adapte=
r *adapter,

[ ... ]

> +static void e1000_mac_link_down(struct phylink_config *config,
> +				unsigned int mode, phy_interface_t interface)
> +{
> +	struct e1000_adapter *adapter =3D e1000_from_phylink(config);
> +	struct e1000_hw *hw =3D &adapter->hw;
> +
> +	mutex_lock(&adapter->phylink_lock);
> +	WRITE_ONCE(adapter->phylink_up, false);
> +	WRITE_ONCE(adapter->link_speed, 0);
> +	WRITE_ONCE(adapter->link_duplex, 0);
> +	ew32(TCTL, er32(TCTL) & ~E1000_TCTL_EN);
> +	mutex_unlock(&adapter->phylink_lock);
> +}
> +
> +static void e1000_mac_link_up(struct phylink_config *config,
> +			      struct phy_device *phy, unsigned int mode,
> +			      phy_interface_t interface, int speed, int duplex,
> +			      bool tx_pause, bool rx_pause)
> +{

[ ... ]

> +	WRITE_ONCE(adapter->link_speed, speed);
> +	WRITE_ONCE(adapter->link_duplex,
> +		   duplex =3D=3D DUPLEX_FULL ? FULL_DUPLEX : HALF_DUPLEX);
> +	WRITE_ONCE(adapter->tx_timeout_factor, speed =3D=3D SPEED_10 ? 16 : 1);
> +	WRITE_ONCE(adapter->phylink_up, true);
> +
> +	if (adapter->phylink_tx)
> +		ew32(TCTL, er32(TCTL) | E1000_TCTL_EN);
> +	mutex_unlock(&adapter->phylink_lock);
> +}

[Severity: Low]
Should e1000_set_itr() and e1000_clean_tx_irq() use READ_ONCE() for
adapter->link_speed and adapter->tx_timeout_factor?

e1000_open() enables NAPI and interrupts before calling phylink_start(),
and e1000_close() calls phylink_stop() before e1000_down() disables NAPI,
so e1000_clean() can run concurrently with e1000_mac_link_up() and
e1000_mac_link_down().

While e1000_update_stats() was updated to use READ_ONCE(), e1000_set_itr()
still reads adapter->link_speed directly and e1000_clean_tx_irq() still
reads adapter->tx_timeout_factor directly without adapter->phylink_lock.

This causes a KCSAN data race against the WRITE_ONCE() stores here and
leaves WRITE_ONCE(adapter->tx_timeout_factor, ...) with no paired
READ_ONCE() reader.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-e1000-phyl=
ink-v4-0-849aa0a0bf52@telaak.dev?part=3D2
