Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B69F606A32D
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 15:40:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=3vs5gjLB;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d5ALJsqh
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3696540367;
	Wed,  9 Dec 2026 15:40:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id R23B_cvZbRbR; Wed,  9 Dec 2026 15:40:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 67BFE40386
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796830858;
	b=tNxfrQVJbKMSb0KVnjyuw7eXutyJNekfMjrPX/DO3Pu3aBvAW8Vmy8rrR4FZud5fPvTK
	 k//8IjObJYwZxlUrsRlxjWSZYMu7Z7DJa9LHVmkYAr+MXpDlHw6urWoyqN7vytkeeYI6U
	 xkJTv70v46Y9oxwhJvkH8ldoYIjAnLwc+fz9uttd/+3m/r3/FrepeYwytt+YYDkUu8rdE
	 iuQPYKZoqdr8+/XYQqUUa2LkONIPf8ak7VcLZfqxnm5KjKDPpHgdFenIaME7lsMRGlJSs
	 7hKLzy5dyRFHXtUoJfQoqMXngdnK2bBeFXN8IH42L1Ifbi4SdH+qOccsi+8ijU39uEw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796830858;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=EclTD341D6azezK87g6nbDqwTTutKMzvCSwFekK/yaM=;
	b=hn5Qt4yI1MLds8mM2MgUJ6RiTZ7ok/QcJNfHx7o1Oosmc/hY0ySg9E1ZSjd2X9dMHCjk
	 0Ck//ntsjoOv5qJIp7l8C4ClYXJmTPH8Bud+KXtdGVXkqmIZHLBJx9kC+kamTHHZKQa2G
	 TYKVvnmkizOkiIFfmeBHap8E1tKTphOQKIGVbH+B+mxOBBbOdfxc8W3cUcjce2aPGQVpJ
	 U2mxA2JHOzb2bUXFq72xx2FQOkUnvNWThjvn2962WsiSkiG+41ZicYK6Sn+P79lCK+HMJ
	 09U/huyz6sQyKDZTSTZQ7dKTRkwja5qBMTojcAT6h9Kk5ex8DcPaaPT0LbSBjG18zzA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d5ALJsqh;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796830858;
	bh=EclTD341D6azezK87g6nbDqwTTutKMzvCSwFekK/yaM=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=3vs5gjLBq2iwd5nbhPbGtq52ul17omCazyXRwOxIOc1kRkO1eecK0svEzeddObJju
	 KRWaMPOb0Ea2oA1W509x0lWapzlU+q7kkRo/jjdGc2XdZYwdt9hAlUe8t97jO3mo6/
	 zHwV4ozue9BpT94/0VnLXUtPL/xpHZt09bWr+CqJmtnhDHNl5nJqI+YXWO9Ux/yOHX
	 D6OJ6QUtTm4k32cr1u/011aeMwR6U4WLloZ+IBe36pJZBzZsmgYjF4cgXY/734iNmN
	 sr8SLyPFlE5QB8A/aTu8P701U12cTngYYuWJrC0nMywMA8yS5Iq0S8C7pp/dFflYwi
	 gI+VGdAVfY1ig==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 67BFE40386;
	Wed,  9 Dec 2026 15:40:58 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 995D0317
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 15:40:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8B39440367
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 15:40:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EzbSUnXnvVxt for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 15:40:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6469940386
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=d5ALJsqh
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6469940386
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 15:40:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4E60D62576;
 Wed,  9 Dec 2026 15:40:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E9E651F00A07;
 Wed,  9 Dec 2026 15:40:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796830853;
 bh=EclTD341D6azezK87g6nbDqwTTutKMzvCSwFekK/yaM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=d5ALJsqhKnewujjckL3neBnFheD+DvFMUWI6qDZ1cFHxlcJlbmzr4TWAhLEutI5cw
 4qyNEhQYsu2kTnhw7U/OFyzpMtZseY3npNRb0TIcbOp+6F8UgHJn0Mwsc2qG5KC2iF
 jKusV4fww3M3j6TlRQ5tdeyHx7Z2UCI3yv47H05TpyK35eB7HOq13N/ab5hB6unuIB
 lkV+4iOfK2nX4+dFo8K+90H41UrodUBNHLesUAk5TliZPXU+iQex8WcMjxci24WehF
 gbdcvb39zq8+01pRw87rbSU7GeV8vgzf+n27xew+GSmJ3hKiZhFaLKFOYOUJZBx0t3
 SxRZ1i/mZoxKw==
Message-ID: <sashiko-outbox-259078@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next 2/4] ixgbe: advertise symmetric pause only for
 full flow control
To: "Maxime Chevallier" <maxime.chevallier@bootlin.com>
Cc: intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261208154019.39592-3-maxime.chevallier@bootlin.com>
References: <20261208154019.39592-1-maxime.chevallier@bootlin.com>
 <20261208154019.39592-3-maxime.chevallier@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 15:40:52 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ixgbe: X550EM setup_fc() callbacks still advertise Asym_Pause
  for full FC
- [Low] ixgbe: stale fallthrough comment in ixgbe_setup_fc_generic()
--

commit fd0106ac299e96ff49c50a5285ced2e20c43df17
Author: Maxime Chevallier <maxime.chevallier@bootlin.com>

ixgbe: advertise symmetric pause only for full flow control

This commit separates ixgbe_fc_full from ixgbe_fc_rx_pause in
ixgbe_setup_fc_generic() so full flow control advertises symmetric pause
only, clearing the asymmetric pause bit.

> diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_common.c b/drivers/ne=
t/ethernet/intel/ixgbe/ixgbe_common.c
> index 3ea6765f9c5d8..001578327f9dd 100644
> --- a/drivers/net/ethernet/intel/ixgbe/ixgbe_common.c
> +++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_common.c
> @@ -207,8 +207,6 @@ int ixgbe_setup_fc_generic(struct ixgbe_hw *hw)
>  		 * through to the fc_full statement.  Later, we will
>  		 * disable the adapter's ability to send PAUSE frames.
>  		 */
> -	case ixgbe_fc_full:
> -		/* Flow control (both Rx and Tx) is enabled by SW override. */

[Severity: Low]
This comment still says it falls through to the fc_full statement, which is
no longer true now that ixgbe_fc_rx_pause has its own break.

>  		reg |=3D IXGBE_PCS1GANA_SYM_PAUSE | IXGBE_PCS1GANA_ASM_PAUSE;
>  		if (hw->phy.media_type =3D=3D ixgbe_media_type_backplane)
>  			reg_bp |=3D IXGBE_AUTOC_SYM_PAUSE |
> @@ -216,6 +214,18 @@ int ixgbe_setup_fc_generic(struct ixgbe_hw *hw)
>  		else if (hw->phy.media_type =3D=3D ixgbe_media_type_copper)
>  			reg_cu |=3D IXGBE_TAF_SYM_PAUSE | IXGBE_TAF_ASM_PAUSE;
>  		break;
> +	case ixgbe_fc_full:
> +		/* Flow control (both Rx and Tx) is enabled by SW override. */
> +		reg |=3D IXGBE_PCS1GANA_SYM_PAUSE;
> +		reg &=3D ~IXGBE_PCS1GANA_ASM_PAUSE;
> +		if (hw->phy.media_type =3D=3D ixgbe_media_type_backplane) {
> +			reg_bp |=3D IXGBE_AUTOC_SYM_PAUSE;
> +			reg_bp &=3D ~IXGBE_AUTOC_ASM_PAUSE;
> +		} else if (hw->phy.media_type =3D=3D ixgbe_media_type_copper) {
> +			reg_cu |=3D IXGBE_TAF_SYM_PAUSE;
> +			reg_cu &=3D ~IXGBE_TAF_ASM_PAUSE;
> +		}
> +		break;

[Severity: Medium]
Should ixgbe_setup_fc_backplane_x550em_a() and ixgbe_setup_fc_x550em() in
drivers/net/ethernet/intel/ixgbe/ixgbe_x550.c also be updated for
ixgbe_fc_full?

Both callbacks still fall through from ixgbe_fc_rx_pause into ixgbe_fc_full
and advertise both symmetric and asymmetric pause in IXGBE_KRM_AN_CNTL_1.
On X550EM_a and X550EM_x backplane/KR adapters, full flow control remains
indistinguishable from rx-only pause on the wire and disagrees with what
ixgbe_get_link_ksettings() reports to ethtool.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208154019.3959=
2-1-maxime.chevallier@bootlin.com?part=3D2
