Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2369606A31A
	for <intel-wired-lan@archiver.kernel.org>; Sat, 12 Dec 2026 04:54:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=gO8kxLQ2;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZUQL+IR6
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CE4BF81E6D;
	Sat, 12 Dec 2026 04:54:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RSWu7wkdklpt; Sat, 12 Dec 2026 04:54:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org F0B6D81E75
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797051269;
	b=nX6DJuoy5/9S9+fRHcQc0UF5O6tqg7rcbjWv0vTVsrLvy/QzUmhGZ/iP4/QysGFKSlyA
	 590tgQLXnQaLG0zyOa6oE9lljvC/war1SmdUVbnLy5rCwa9qGIiTAHeVJSqZFYWB2XgQo
	 7aW/bMkPPd4dyHbgBUwQAZbYP+qCfB7ODsRwAqrhYB5dAhX99rGlF0Bji0RCNeqYbqnNf
	 hzzoMWuWNYCWjGQW0F8I+bv67moKwv8WmvUYm0p4mrrXesbrU6CwQurd87QC8zBh1b067
	 3QTTe/d9P0Z7++s1OiLzJx0jfyrQNkgURcGULhfD830ZzNKRb7CB/Rr85uF8rxR3c/A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797051269;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=RPwhu/5BU6W2ExTfOtxCyd04OzKk87UX97f5F6fdB/g=;
	b=ad79kkhCuY8l0g/OFs6kCh4qSk8Ts4ZL/9rywqSspPmZxxLzbgxt8yszRAH5ZdYx/RRV
	 7kXE6NWNRklzO9QYyHLrVd6Bw8IuDhkx9VlfarspRnDUrCtWAJN+hO2CxsVdMNKGtMRrd
	 U4BNHvBKDh/gAiz/JkFIPLC91GaiA8Wg8vJu3J03OJSefgFyfGpcOt/jpO3E3yfsUnWzl
	 6i8SWiqLKMu+GLcU5mwZPCwSUGdzL3ZD356Scn2W84lpIjfbsJxCojZ57AmdaN05Mtf+5
	 SPBJOqW/zlqnEttxP2cNUrzImQQdViryVpzntMeJplQA75HtSvSUWl8873vB0cWUKXQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797051269;
	bh=RPwhu/5BU6W2ExTfOtxCyd04OzKk87UX97f5F6fdB/g=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=gO8kxLQ2raeTBcB74XzewnDcisohPhyuGLB5TsHtXdPefOz8zJLrGqHTX/drqB9ac
	 R0HsIExXfqgUZZRZA/brmdBF710sdo4DK43V9Nw+DMLjFoYuC2vE5XmVBR9Oay+6Au
	 i5B49YkY0yxIMJf292JKT2syabZvcrUFPuriktT4oSu75+iuhGWpErVSYm0liFgTba
	 gkJdOM6FVYCzwAjiuDdJ0H0TznbZ2ZpVrv3mdWjNHbK6uoOv7Ac7gAjfuQsH8Alqhr
	 bxYCOW/pFL7dB6/XvL/VyKsiTS04TAxJq6MB29LQS+6kCtDCl4giEjKiAYq1KJzvWN
	 JKuZhUaj3uECw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id F0B6D81E75;
	Sat, 12 Dec 2026 04:54:28 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9B1F2750
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 04:54:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8D0026064A
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 04:54:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id niZuJn_iZMkL for <intel-wired-lan@lists.osuosl.org>;
 Sat, 12 Dec 2026 04:54:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8351E60632
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=ZUQL+IR6
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8351E60632
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 04:54:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 77F6460D9F;
 Sat, 12 Dec 2026 04:54:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 177651F00936;
 Sat, 12 Dec 2026 04:54:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797051264;
 bh=RPwhu/5BU6W2ExTfOtxCyd04OzKk87UX97f5F6fdB/g=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ZUQL+IR6HNaj6uodTbK5yBub0OOzbkLcVEa+E590DlacLxSDtQcVEJV6HntowVNf9
 xHcgjagMCBWdrUHRtjdqiFrrYaxCxk7yIQYUd/0/FjBFHIZ81UgBNO94QHVzFygM+C
 DeTomWkDpF3HBav7LNiUZffbj4piSTOOXayXvo+0J62IUaH9bLgJ2VYqO04k9cI2dC
 c9Iug6TkuFS4vRadGdMLSuHvaENeugesz3msFhcUo6DLnLCSYR9wgmtO92QbxK/95I
 Ig+AT6a6Fg3evhYnDi6RdBEEDJJbWomq/wMm6sPrCwoRzmcso2DFQDmsMgLrqXWK+G
 9KhmmBE11XAEw==
Message-ID: <sashiko-outbox-265033@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-net v2] i40e: report media type BASET for
 1000BASE_T_OPTICAL PHYs
To: "Alex Guo" <alexguo1023@gmail.com>
Cc: intel-wired-lan@lists.osuosl.org
In-Reply-To: <179696485370.2234001.6506571797373415653@gmail.com>
References: <179696485370.2234001.6506571797373415653@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 04:54:23 +0000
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
- [Medium] i40e: BASET media type for 1000BASE_T_OPTICAL unlocks autoneg
  disable
- [Medium] i40e: commit message misstates 1000BASE_T_OPTICAL link-up
  ethtool state
--

commit 2e69d2d27412be3bcba272818b63538a14785422
Author: Alex Guo <alexguo1023@gmail.com>

i40e: report media type BASET for 1000BASE_T_OPTICAL PHYs

This commit maps I40E_PHY_TYPE_1000BASE_T_OPTICAL to I40E_MEDIA_TYPE_BASET
in i40e_get_media_type().

> i40e_get_media_type() maps PHY types to a media type but has no case for
> I40E_PHY_TYPE_1000BASE_T_OPTICAL, so it falls to the default and returns
> I40E_MEDIA_TYPE_UNKNOWN. When the link is up, i40e_get_settings_link_up()
> reports this PHY type as 1000baseT_Full, but with an unknown media type
> the port is reported as PORT_OTHER without the TP mode, and
> i40e_set_link_ksettings() refuses changes with -EOPNOTSUPP while the
> link is up.

[Severity: Medium]
Does i40e_get_settings_link_up() actually report 1000baseT_Full for
I40E_PHY_TYPE_1000BASE_T_OPTICAL?

After setting 1000baseT_Full, i40e_get_settings_link_up() intersects the
link masks with i40e_phy_type_to_ethtool(), which maps
I40E_CAP_PHY_TYPE_1000BASE_T_OPTICAL to 1000baseX_Full.  That clears
1000baseT_Full unless hw->phy.phy_types also has 1000BASE_T or SGMII.

As a result, safe_ks.link_modes.supported in i40e_set_link_ksettings()
still has no 1G speed mode, so advertising 1000baseT_Full or
1000baseX_Full fails with -EINVAL in bitmap_subset(), and forcing
SPEED_1000 fails with -EOPNOTSUPP.

[ ... ]

> diff --git a/drivers/net/ethernet/intel/i40e/i40e_common.c b/drivers/net/=
ethernet/intel/i40e/i40e_common.c
> index 026b35e5a0003..4182f1ece8705 100644
> --- a/drivers/net/ethernet/intel/i40e/i40e_common.c
> +++ b/drivers/net/ethernet/intel/i40e/i40e_common.c
> @@ -592,6 +592,7 @@ static enum i40e_media_type i40e_get_media_type(struc=
t i40e_hw *hw)
>  		break;
>  	case I40E_PHY_TYPE_100BASE_TX:
>  	case I40E_PHY_TYPE_1000BASE_T:
> +	case I40E_PHY_TYPE_1000BASE_T_OPTICAL:
>  	case I40E_PHY_TYPE_2_5GBASE_T_LINK_STATUS:
>  	case I40E_PHY_TYPE_5GBASE_T_LINK_STATUS:
>  	case I40E_PHY_TYPE_10GBASE_T:

[Severity: Medium]
Is it safe to allow disabling autonegotiation on
I40E_PHY_TYPE_1000BASE_T_OPTICAL?

In i40e_set_link_ksettings(), hw->phy.media_type !=3D I40E_MEDIA_TYPE_BASET
is the only guard blocking userspace from clearing I40E_AQ_PHY_ENABLE_AN.
Returning I40E_MEDIA_TYPE_BASET silently lifts that restriction without
hardware verification or mention in the commit message.

If firmware rejects clearing I40E_AQ_PHY_ENABLE_AN in
i40e_aq_set_phy_config(), i40e_set_link_ksettings() has already called
netif_carrier_off() and netif_tx_stop_all_queues() without restoring them
on error, leaving the interface down.

When the link is down, I40E_MEDIA_TYPE_BASET also causes
i40e_get_link_ksettings() to report PORT_TP and TP alongside
1000baseX_Full from i40e_phy_type_to_ethtool().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179696485370.223400=
1.6506571797373415653@gmail.com?part=3D1
