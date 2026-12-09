Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2369606A32D
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 00:24:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=czlb/VGG;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eeD06ZYt
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id BA2FB60AEF;
	Wed,  9 Dec 2026 00:24:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bhM28ZLuDQke; Wed,  9 Dec 2026 00:24:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D6D2F60AE3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796775839;
	b=TcaVZ7z6SX91lwxJFqU+2fywQjbb6vf6YbHMJ5k2LWAspQhludC7inUivj7IB18IdVOt
	 KpWwZpQH2MY+/DtHSpPrlH0AMRErMepyTBVbWlO+WDB0nuFqaQdm9wPDUe0QQXVHPuGsA
	 m7YMORSuukczkrsrs42rac+fcj1QPRPup2x62WOzU/AkV26NnoYJBIPe0EEnaNiwUfZ8f
	 UCDO4wXp4F4On20aZ+WpiaZSCMXhK+rTTdhxHu1r12wSi8ALtph8113E83t5E4s/SE6vh
	 uMbl5w3imOrUKDWaXz1pSX7M5Wxa36PINrVmuLAKy1f+1bk9EWGrzDg4XE5xZ7vsFNQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796775839;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=1fEq4/1+w+kPp4lmlyZlVwEnLC/avgGRyV9YoCluyzs=;
	b=a6aiS8p8cjEl2QnNzTHqsJuiPwO1FAB4Qt7/qP8gOAoPy2sGg9IMK46qhr80PkV7xD5S
	 sA85lSMbockAu81wsy/rDfVVpG1SIHD09RFl98BmetE9y1i20x0u426wPavuZ++Vq3WaB
	 bRXOXaH2mjC/tzf8eqvPoWVqnWltTO0y3YTxgSgNkyS2vFEDcE/mX8XoP8r1zdtdqditF
	 1ZdDJy/H2lP+8rG7B7mlghgo5Ri220UovJj5yexaMPv4nAE1TjYh1vr4rgaedh/kCk5J8
	 W9L62RqbQICU48KOJR/kQ0R33u5E6Yb6dBpfdRsMkw7y12y3wVgMOwq+RDtrEeyNrvQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eeD06ZYt;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796775839;
	bh=1fEq4/1+w+kPp4lmlyZlVwEnLC/avgGRyV9YoCluyzs=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=czlb/VGGjKCD6huvgM+0zG3cArmeM4N+QLHgU/E2+R4igX0Y4f3pjv6/BewvCpqXK
	 XjZMfbz5o/gyi4t8Qx1TcSSMvr+KlLDkRuit2e528DlJYyzQgXYz0NZOqhiI/di93h
	 IDtOwaswbl8SsyZ4JpA92hweSJ2GJVaRP4+a8rD9JyQS0plh1URvBWY0rU6AOoOSeb
	 fLyEcVMOFEpYY8QP8wTvdNLJSGDuQE9a0S6HWiYtKP5gWh3jpVK7dE+A9wX8XwmeGb
	 4O/v4Wd7XdN9fgqAgCkV4frFQPw6xKzLTJPxYJAUUY2PplwqleAMCiYMoLTMHN5I4n
	 V8SAvjMEq3FiQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D6D2F60AE3;
	Wed,  9 Dec 2026 00:23:59 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 5D93F18CE
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 00:23:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5796660AE4
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 00:23:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iEQ496oWBhcm for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 00:23:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2186060AD8
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=eeD06ZYt
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2186060AD8
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 00:23:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4CC2E60D6D;
 Wed,  9 Dec 2026 00:23:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9D951F0092B;
 Wed,  9 Dec 2026 00:23:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796775833;
 bh=1fEq4/1+w+kPp4lmlyZlVwEnLC/avgGRyV9YoCluyzs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=eeD06ZYtqVMyQ7hA5P4C3OABtZcl+sWdIuVq6vejJ812Zj4fYtYv0M8N8Bp51RC/u
 o19X77s3AuTiFTOhRjLhO1EpdxOkVF18/3fc2sUZknwhkSmiJ25Bv2NmJ4zPRDtjmn
 PCbrNflEEMG/PRE+pwXIKdfeuENsS9WrDWu0mdO6rwhQnAkaeo66liuZOQ21R4BD6g
 W2VlyAPCR+tBDocoKXa7WE/DvGqscEJHuB9SbllmrXF5mc4cWupAAKAGakz5BSKjlw
 0C35cNcwiWCpm97cvqacHPSxxsKORhSFGU/hxrILapRSwmFY/43O8pSZmYwUUJsP/s
 y03YpKMkzyODg==
Message-ID: <sashiko-outbox-257709@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next v3 2/4] e1000: use phylink for a CE4100 fixed link
To: "Joseph Telaak" <joseph@telaak.dev>
Cc: intel-wired-lan@lists.osuosl.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-e1000-phylink-v3-2-c9976c2047b7@telaak.dev>
References: <20261207-e1000-phylink-v3-0-c9976c2047b7@telaak.dev>
 <20261207-e1000-phylink-v3-2-c9976c2047b7@telaak.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 00:23:52 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] e1000: data race on link_speed, link_duplex, and
  tx_timeout_factor under phylink
--

commit 882846a680a0576acdd3b4d4781138a363bf654c
Author: Joseph Telaak <joseph@telaak.dev>

e1000: use phylink for a CE4100 fixed link

This commit adds phylink support to e1000 for CE4100 MACs connected over a
fixed RGMII link, letting phylink manage link state, ethtool link and pause
settings, and MII ioctls while forcing the MAC to the resolved parameters.

> diff --git a/drivers/net/ethernet/intel/e1000/e1000_main.c b/drivers/net/=
ethernet/intel/e1000/e1000_main.c
> index a52fff0259a17..fed2c0738a934 100644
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
> +	adapter->link_speed =3D 0;
> +	adapter->link_duplex =3D 0;
> +	ew32(TCTL, er32(TCTL) & ~E1000_TCTL_EN);
> +	mutex_unlock(&adapter->phylink_lock);
> +}
> +
> +static void e1000_mac_link_up(struct phylink_config *config,
> +			      struct phy_device *phy, unsigned int mode,
> +			      phy_interface_t interface, int speed, int duplex,
> +			      bool tx_pause, bool rx_pause)
> +{
> +	struct e1000_adapter *adapter =3D e1000_from_phylink(config);
> +	struct e1000_hw *hw =3D &adapter->hw;
> +
> +	mutex_lock(&adapter->phylink_lock);
> +	hw->forced_speed =3D speed;
> +	hw->forced_full_duplex =3D duplex =3D=3D DUPLEX_FULL;
> +	if (tx_pause && rx_pause)
> +		hw->fc =3D E1000_FC_FULL;
> +	else if (tx_pause)
> +		hw->fc =3D E1000_FC_TX_PAUSE;
> +	else if (rx_pause)
> +		hw->fc =3D E1000_FC_RX_PAUSE;
> +	else
> +		hw->fc =3D E1000_FC_NONE;
> +	hw->original_fc =3D hw->fc;
> +
> +	e1000_setup_forced_link(hw);
> +	e1000_set_fc_watermarks(hw);
> +
> +	adapter->link_speed =3D speed;
> +	adapter->link_duplex =3D duplex =3D=3D DUPLEX_FULL ? FULL_DUPLEX :
> +						       HALF_DUPLEX;
> +	adapter->tx_timeout_factor =3D speed =3D=3D SPEED_10 ? 16 : 1;
> +	WRITE_ONCE(adapter->phylink_up, true);
> +
> +	if (adapter->phylink_tx)
> +		ew32(TCTL, er32(TCTL) | E1000_TCTL_EN);
> +	mutex_unlock(&adapter->phylink_lock);
> +}

[Severity: Low]
Is there a data race on adapter->link_speed, adapter->link_duplex, and
adapter->tx_timeout_factor here?

e1000_mac_link_up() and e1000_mac_link_down() run from phylink_resolve()
under adapter->phylink_lock and annotate adapter->phylink_up with
WRITE_ONCE(), but assign link_speed, link_duplex, and tx_timeout_factor
with plain writes.  Previously e1000_watchdog() updated link_speed and
link_duplex itself before calling e1000_update_stats(), so it did not race
with itself.

Under phylink, e1000_open() triggers both E1000_ICS_LSC and phylink_start(),
allowing phylink_resolve() to run concurrently with e1000_watchdog():

CPU0 (kworker)                    CPU1 (kworker)
phylink_resolve()                 e1000_watchdog()
  e1000_mac_link_up()               e1000_update_stats()
    adapter->link_speed =3D speed       if (adapter->link_speed =3D=3D 0)
                                        <-- data race

e1000_update_stats() reads link_speed and link_duplex without phylink_lock
or READ_ONCE(), and NAPI softirq readers e1000_set_itr() and
e1000_clean_tx_irq() similarly read link_speed and tx_timeout_factor.  This
causes KCSAN data race warnings and permits inconsistent scalar reloads
across checks in e1000_update_stats().

Using WRITE_ONCE() when updating these fields and READ_ONCE() in the
lockless readers would avoid the data race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-e1000-phyl=
ink-v3-0-c9976c2047b7@telaak.dev?part=3D2
