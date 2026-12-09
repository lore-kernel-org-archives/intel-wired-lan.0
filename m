Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82DF9606A32D
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 15:40:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=sYPSQzRp;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZYpglCxO
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5CC7E403E4;
	Wed,  9 Dec 2026 15:40:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CHL1of7UUu0J; Wed,  9 Dec 2026 15:40:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7C9D640386
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796830857;
	b=mNIZXDD7kRoB5vef6iKxQQTspVvT51ebA48QFI63DDtYhCYwb/Ah4qHJBqYeCqc5g+li
	 ESgD9T3XB9iFym0Dgj9dBIh4kK004byXM/H7OFdemPm2iYan6WRAghxFepADIYWTKp1y8
	 ebttDWVeJHEQft7BOMpGiISRnTGDQrWznP7ZjsrSM/NtDYg8Y3yfl9ci91Hi8BfP51cAL
	 MkyxLEBCsq3gcQjuVIyKttelCyFo7amhVCLgHyGpWrq5xxmYdbdynzPLzGrgckV3ko0Wh
	 egV+4gb74vDe4kCThaemY6zfxPWXz/yXQKzszTz2cU1SUFptTbrtsZcCfOq/LT32tFA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796830857;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=g8aFmTCM38NtL9okGsxiZlGg8f47h11HBwOSVoILSKM=;
	b=dsi1ahkmVf5pX5NZAyYvhvB5DFQUtwun9QoWlDzIzvNnn37LXGGZy+loe0uWYYs0/woy
	 s5g9FFXATdMxlsnWGzebDJloimxYs6mEeqz6WsZKvNDK8WfL78UKjXRW1jt8VMeDsRVc8
	 lV5IOcDo1ELBwh1C5FAqSqzQ5jUbFdSw14fIqkiC7/wboVBweU8TJ+qOsyLWdC0+nSxHw
	 Fo8PGq4We6Pp2F76WoLJeNkcFyzTL5Xpoaln51u+P6WzjsL1i4CntLFlN8rgVaN14Cl3d
	 xiOlKkreuZsfmfKIPdwpd3tiOwmH4wzowRg3Xq3fFuwzzdypoxnOIm2NPmAx9I4EFqQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZYpglCxO;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796830857;
	bh=g8aFmTCM38NtL9okGsxiZlGg8f47h11HBwOSVoILSKM=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=sYPSQzRpSrl+rHm+dFy5iHKweQGzdasbzdq6wAHXOS/uYIGKYGlVoKZpgrOavMrzq
	 9cvW7fEeyB7Qvb1jecxbhcE6q8qz6tY7mi4pZMCPxhbQUIWcMmgcyfRMXeX97Fcn6Y
	 AvMsneQeWUPqPzCDlmuFFSlCvlAKIqHTmufLcsUFgEeJaEyoImcZBA0W+AbbY7s/0W
	 xIvV+VOwcGOmb9734iDSIKRFwayiPFNw2jO484dwtNxBVcQVJLDxyL4gdPDluMXOUn
	 FewSLi+g10svXgdEsQ0IHflEIiMX4hcx8r081dE5Ni9vovVZfe/yZOwbkpM+bKSGu2
	 4xs46a1JwQCrA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7C9D640386;
	Wed,  9 Dec 2026 15:40:57 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 733A0317
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 15:40:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 65064403C4
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 15:40:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aODhxgikmD_R for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 15:40:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6451540367
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=ZYpglCxO
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6451540367
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 15:40:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E45636256B;
 Wed,  9 Dec 2026 15:40:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 875591F00936;
 Wed,  9 Dec 2026 15:40:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796830853;
 bh=g8aFmTCM38NtL9okGsxiZlGg8f47h11HBwOSVoILSKM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ZYpglCxOd8nHOnMN/FjyvuNZP7l2QjmxEIQ0Jx9izdEB+wXJg3fKGiQMsy+36OSdH
 Q1ZKSvxRG7V8pR0yWa49V5DYSdSsb7snPCJLsn28Z0mMlKIEjvvv+S1+2o1I7NXIF9
 nri/NexxjJlMBBiUfrnmQtuVdKGJLLEPmSSiyPlnsrGcG2QL/n++SyRuDHdd8WVEiM
 xf7AXYekNsZ4pbJxodTQwMoXcEqYRGVuIF05MY5OQfsjhhP2Xx92AWGDqjQDy4yQZb
 eVWARHSlzyy2C0NddaRu+XoGgAld6PLUtgflHkqKsu0RQSZl4M+5dcTm8hLeLZzEcy
 obtRv7lB8QI5w==
Message-ID: <sashiko-outbox-259080@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next 4/4] ixgbe: report the requested pause settings
 when pause autoneg is on
To: "Maxime Chevallier" <maxime.chevallier@bootlin.com>
Cc: intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261208154019.39592-5-maxime.chevallier@bootlin.com>
References: <20261208154019.39592-1-maxime.chevallier@bootlin.com>
 <20261208154019.39592-5-maxime.chevallier@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 15:40:53 +0000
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
- [Medium] ixgbe: ixgbe_get_pauseparam() reports stale current_mode when
  autoneg is off
- [Low] ixgbe: commit message example inverts Pause and Asym_Pause
  advertisements
--

commit 00006abd7bea039822e1134a85073b966c075f1a
Author: Maxime Chevallier <maxime.chevallier@bootlin.com>

ixgbe: report the requested pause settings when pause autoneg is on

This commit updates ixgbe_get_pauseparam() to report hw->fc.requested_mode
instead of hw->fc.current_mode when flow control autonegotiation is
supported and enabled.

>  - locally, user asks pause RX on TX on, autoneg on
>  - We advertise Pause + Asym
>  - The peer advertises Asym
>  - We resolve to "rx on tx off"
>
>  - User changes pause settings to RX on TX off
>  -> this is what the HW already uses, we skip the reconfiguration, where
>     we should actually have reconfigured as we need to update our
>     advertisement to "Pause" only.

[Severity: Low]
Are the Pause and Asym_Pause advertisements inverted in this example?

In ixgbe_setup_fc_generic() and ixgbe_get_link_ksettings(), ixgbe_fc_full
(rx on, tx on) advertises Pause only, whereas ixgbe_fc_rx_pause (rx on,
tx off) advertises Pause + Asym_Pause.  In ixgbe_negotiate_fc(), local
Pause only against peer Asym_Pause resolves to ixgbe_fc_none.

> diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c b/drivers/n=
et/ethernet/intel/ixgbe/ixgbe_ethtool.c
> index 7d16b5be2f8ad..850a632dc2091 100644
> --- a/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c
> +++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c
> @@ -556,18 +556,22 @@ static void ixgbe_get_pauseparam(struct net_device =
*netdev,
>  {
>  	struct ixgbe_adapter *adapter =3D ixgbe_from_netdev(netdev);
>  	struct ixgbe_hw *hw =3D &adapter->hw;
> +	enum ixgbe_fc_mode mode;
> =20
>  	if (ixgbe_device_supports_autoneg_fc(hw) &&
> -	    !hw->fc.disable_fc_autoneg)
> +	    !hw->fc.disable_fc_autoneg) {
>  		pause->autoneg =3D 1;
> -	else
> +		mode =3D hw->fc.requested_mode;
> +	} else {
>  		pause->autoneg =3D 0;
> +		mode =3D hw->fc.current_mode;
> +	}

[Severity: Medium]
Can reading hw->fc.current_mode in the else branch still report stale pause
settings and cause ethnl_set_pause() to skip reconfiguration?

ixgbe_set_pauseparam() only updates fc.disable_fc_autoneg and
fc.requested_mode, leaving fc.current_mode unchanged.  Neither
ixgbe_reinit_locked() nor ixgbe_reset() updates hw->fc.current_mode; it is
only synced later by ixgbe_watchdog_update_link() once the link is up.

Disabling pause autoneg when requested_mode differs from the negotiated
current_mode immediately reports the stale current_mode in ethtool -a and
in the synchronous netlink notification.  A subsequent ethtool -A request
matching that stale state is then skipped by ethnl_set_pause().

Reporting hw->fc.requested_mode whenever set_pauseparam is supported, or
updating fc.current_mode synchronously when autoneg is disabled, would
avoid this mismatch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208154019.3959=
2-1-maxime.chevallier@bootlin.com?part=3D4
