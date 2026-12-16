Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 026E7606A33A
	for <intel-wired-lan@archiver.kernel.org>; Wed, 16 Dec 2026 18:31:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Omgxrekf;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cTOytM0T
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CDC408125E;
	Wed, 16 Dec 2026 18:31:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LODcrbyOW4B7; Wed, 16 Dec 2026 18:31:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D1B4281FD9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797445886;
	b=FKWLeLtedPxaOgkrpDZ1LsA16YyEioHGmdpFT48RFciol1cQCEy9nL6hLj9bx/bwkxxN
	 AOtmzdsP3jxlEzS1Ikx8yx6G/1V5LEOuAiSGKnYEj9MtzdIZjCDoY3kIzQ2/w0CLeyPP8
	 Dy3wcPVcaQPa3mJB0NQecPVTv2FXbHG/S6X6Ky9OZHQiJtzkB2jCXeE1iPqsTE8y5oFgp
	 +WfREeAo5FT7ZakHWoCdE9MBgIijNls7aMu4rRrV2V64O/H3Hh8IBeMaqMpX0HzfHxAA1
	 fRVLBxXIejOzJ4WOJjthD1tImK9qjGHe4qBYyihWlJL7gCtQIudq/jHJ9URt+6GcDQQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797445886;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=O6Seu2LMaAr6t34XzKSXo6FdNT/JMUt17ruCiDW+cSM=;
	b=OSxwUhJekH4hgbrXrH1WXJsgQdgT77BxloyR3iuu15MIQME69OMzlnCsmCi7KSs3Lzy4
	 b9T4uakWA46+LBE4tS39AzDMIpj9k7behED0vW3Hicj3m9QZVcQqdQnYUZuHMmmAs+K+o
	 G9/bMuAm2umhKlekpnHilTbw2ezwVkshiocm5cGpkexLTS5bDki/Hic8l6iw0KmV1KJPZ
	 QDiBC4ATNVvaoH+kZVOLp7gJV8IJvzeeUP3f7/2xwZmhyZQbwIvdvZ+KjzvwuJ7HkkjYS
	 8dV6+sy4i0ye1J+9Id5CMjMdKP8hcbZCdOsIHx0IYuz6Ms4UHvjNLwZJRQGhZQCUlMQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797445886;
	bh=O6Seu2LMaAr6t34XzKSXo6FdNT/JMUt17ruCiDW+cSM=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=OmgxrekfCYW+wtz+VqNutIfLRgZTJmfmsOBhzfq2LqoT4UuRvO0YGChG3Mrg8j1+d
	 4JFm7G6boagGG+lInumEVt0cT0SaI55WWVsSyvFPVQteQeQAsjAxUizeiaREFymurk
	 a15QUNzB8IDJDwPngLXa3pHeEWsvV9/UF3SwI/rrcMc1PSKNHoUwCXjM5961g+ev/c
	 lX3yTCy1VCivYGBezcUhupJWxkILmSREoDFaIDzvKqrTP2uFILr/w4O6a4y5E7Ttu1
	 7eOU1W8Q0DzuYfSXD5uKMT5mUjUBIaPERhzqFhyE5ul8OjXdZMTOtugDe3Tnh2lxga
	 sb9P9K+ud/ZmQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D1B4281FD9;
	Wed, 16 Dec 2026 18:31:26 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id E247925C
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 18:31:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E013B60ADD
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 18:31:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zkzuZ7TyO3bM for <intel-wired-lan@lists.osuosl.org>;
 Wed, 16 Dec 2026 18:31:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D502B608B9
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=cTOytM0T
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D502B608B9
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 18:31:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BB10A40285;
 Wed, 16 Dec 2026 18:31:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B5301F00936;
 Wed, 16 Dec 2026 18:31:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797445883;
 bh=O6Seu2LMaAr6t34XzKSXo6FdNT/JMUt17ruCiDW+cSM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=cTOytM0TtyOOBt5EHAJIQsBa/CSMXTNbVF5z4doo3xbB+s0dAmQ0/VSrHlI/Utp2Q
 HhVUfgUD4Avv/v0G7pVF2uYZF2JiZBO9RtAmM8XtWn+Ch25ZB9XcAunZPUGvqLGrDH
 /sjvB0ryV6lKNmv99haX0auwpfVJm/ibwCt+KCzg8U03+rnriXuzrUqTgdoH+ZE0vx
 wuv18NOXQfIuDOXFGmmUDbuRt1JLQ+Vj0aL6O1KLuC39dgxwW+idue/nHbqi3gUET0
 ftIDyOW/fpG2WjNY51JXmswNmGXH/Jp0kJXyKZEDei+YdMLjo/UtM/adulh6xX63a0
 VNcXDAgVlJmmg==
Message-ID: <sashiko-outbox-273647@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next v3 1/3] igb: set up flow control even when the
 PHY reset is blocked
To: "Maxime Chevallier" <maxime.chevallier@bootlin.com>
Cc: intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261215183039.529753-2-maxime.chevallier@bootlin.com>
References: <20261215183039.529753-1-maxime.chevallier@bootlin.com>
 <20261215183039.529753-2-maxime.chevallier@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 18:31:23 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] igb: igb_setup_link() overwrites active SoL/IDER link flow
  control
- [Medium] igb: igb_setup_link() zeroes FC watermarks while TFCE is
  enabled
--

commit 98b8f0672c01e6bfcb0b0ec61fa7413e46f33dc9
Author: Maxime Chevallier <maxime.chevallier@bootlin.com>

igb: set up flow control even when the PHY reset is blocked

This commit moves the igb_check_reset_block() check in igb_setup_link() so
that it only guards hw->mac.ops.setup_physical_interface(), allowing the
default flow-control mode and MAC flow-control registers to be programmed
even when PHY reset is blocked.

> diff --git a/drivers/net/ethernet/intel/igb/e1000_mac.c b/drivers/net/eth=
ernet/intel/igb/e1000_mac.c
> index 2bcce6eef0c70..02d3032812f88 100644
> --- a/drivers/net/ethernet/intel/igb/e1000_mac.c
> +++ b/drivers/net/ethernet/intel/igb/e1000_mac.c
> @@ -679,12 +679,6 @@ s32 igb_setup_link(struct e1000_hw *hw)
>  {
>  	s32 ret_val =3D 0;
> =20
> -	/* In the case of the phy reset being blocked, we already have a link.
> -	 * We do not need to set it up again.
> -	 */
> -	if (igb_check_reset_block(hw))
> -		goto out;
> -
>  	/* If requested flow control is set to default, set flow control
>  	 * based on the EEPROM flow control settings.
>  	 */

[Severity: Medium]
Can populating hw->fc.current_mode from the EEPROM while skipping
setup_physical_interface() overwrite flow control on an active SoL/IDER lin=
k?

Previously, returning early when igb_check_reset_block() was set left
hw->fc.current_mode at e1000_fc_default (0xff), so igb_force_mac_fc() inside
igb_config_fc_after_link_up() returned -E1000_ERR_CONFIG without touching
E1000_CTRL.

With hw->fc.current_mode now set to a valid EEPROM mode,
igb_config_fc_after_link_up() succeeds at igb_force_mac_fc() and immediately
writes E1000_CTRL.{TFCE,RFCE} before checking MII_SR_AUTONEG_COMPLETE or
duplex, which can force flow control onto a forced-speed or half-duplex lin=
k.

Even on an autonegotiated link, igb_config_fc_after_link_up() checks
hw->fc.requested_mode =3D=3D e1000_fc_full when both peers advertise symmet=
ric
pause, so an EEPROM default of e1000_fc_none or e1000_fc_tx_pause will drop
the active link to e1000_fc_rx_pause and disable TX pause.

In addition, __igb_shutdown() -> igb_power_up_link() -> igb_setup_link() wi=
th
manageability pass-through enabled will clobber negotiated current_mode back
to requested_mode, and igb_setup_srrctl() will alter multi-queue
E1000_SRRCTL_DROP_EN behavior from what 0xff previously selected.

> @@ -702,10 +696,17 @@ s32 igb_setup_link(struct e1000_hw *hw)
> =20
>  	hw_dbg("After fix-ups FlowControl is now =3D %x\n", hw->fc.current_mode=
);
> =20
> -	/* Call the necessary media_type subroutine to configure the link. */
> -	ret_val =3D hw->mac.ops.setup_physical_interface(hw);
> -	if (ret_val)
> -		goto out;
> +	/* In the case of the phy reset being blocked, we already have a link.
> +	 * We do not need to set it up again.
> +	 */
> +	if (!igb_check_reset_block(hw)) {
> +		/* Call the necessary media_type subroutine to configure the
> +		 * link.
> +		 */
> +		ret_val =3D hw->mac.ops.setup_physical_interface(hw);
> +		if (ret_val)
> +			goto out;
> +	}
> =20
>  	/* Initialize the flow control address, type, and PAUSE timer
>  	 * registers to their default values.  This is done even if flow

[Severity: Medium]
Does falling through to igb_set_fc_watermarks() when PHY reset is blocked
risk zeroing E1000_FCRTL and E1000_FCRTH while E1000_CTRL_TFCE is enabled?

If hw->fc.requested_mode lacks e1000_fc_tx_pause, igb_setup_link() skips
PHY/PCS setup and calls igb_set_fc_watermarks(), writing 0 to E1000_FCRTL
(clearing E1000_FCRTL_XONE) and E1000_FCRTH.

When igb_config_fc_after_link_up() later resolves asymmetric TX pause on the
untouched link, it enables E1000_CTRL_TFCE via igb_force_mac_fc() without
reprogramming the watermarks.

Similarly, on non-copper media with autoneg disabled, igb_set_pauseparam()
calls igb_setup_link() directly; skipping igb_setup_serdes_link_82575() ski=
ps
igb_force_mac_fc(), so disabling tx_pause zeroes the watermarks while
E1000_CTRL_TFCE remains set in hardware.

With E1000_CTRL_TFCE enabled and zeroed thresholds without XONE, any RX FIFO
occupancy sends continuous XOFF pause frames without XON recovery, stalling
the link partner and disrupting the active SoL/IDER session.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215183039.5297=
53-1-maxime.chevallier@bootlin.com?part=3D1
