Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7947606A33E
	for <intel-wired-lan@archiver.kernel.org>; Sat, 12 Dec 2026 08:19:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=BGsrgEq6;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UuN4ngxf
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9A81E60B5A;
	Sat, 12 Dec 2026 08:19:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GQVOuWBiXKHT; Sat, 12 Dec 2026 08:19:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C55A560708
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797063555;
	b=j8pXzbNT7nGjDH4yEVJnMdt8O/OexzYlevMVu1gzFVW9xUVBEjISG6DsX0v3YYZ7ZCvz
	 SE5Eelvc0ndBNcJ5GCkeJtwJNVZzaBg9kC63trocoH+ZX50pAzhjf47QBIrHm/WtfJfc+
	 wRSDWDArhugj+F1jc3g2cbwu60aV6v9iyojGtKhiaX6MFASDkmQ9SWRU0HngnhXXQsdsZ
	 qkJQMlGQCQw/c8KHoHF+YAgAHbTgc63FGqsjjHVf/P7cAqNW0tZHB9BwxtLdSTckb7j3k
	 mO86bM0neV002bQVAbhlhy6Ubu5/nhYrQIyVm0f7WIO4D6uQkR7bcCQ6hS+RzTodQUA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797063555;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=eyEa0SznOCsd7nuyLoyipYP86bv9wjCHCGomau6QTM4=;
	b=m2rn2eUfPwS97vUmDHSQmjOpZAjU6h4F2wktDpIu4vTEe2+5PBheZSVhZLkUmypCbss0
	 NrDqg8WKqthrEWvdqrJ4z4jXNn2iF8oLEJ0ocDR2+9s4FXbUey9V06ZIu2+y2ldLdnb7E
	 qaBQoM3NCjUIRKmonzHuypg9JPooQ9Ye3Z+naKT+QvWIfTwtB3XvQImFcW/qVO+K6uQOP
	 oSZYyFEfzLepGHQ7Cq4kcZisQVOHJHB30ztmr3UpqSCBlzpZ9ZYqY8Fv9V86Gcq+VGimz
	 s+nj3zztrDDqAB9Q1ny376ztcPbkSQTDq8EmJuxGZ4aKo01kt2aPydgIAfG12BTE12Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797063555;
	bh=eyEa0SznOCsd7nuyLoyipYP86bv9wjCHCGomau6QTM4=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=BGsrgEq6rWpW1FHcCvHPqLH4vVaDBX2QsnMNMqm9fiiMDrltiCkqxh71MAO7PLzPy
	 PlQbSIlGnYC4OYcWzkSGM4KNaCrETMs8J1GJBNVnXFjuDH9QJZBjmkfwy3s9oNdlvT
	 aBhTvaDPLj9W4ZeWemiyHA7sYuPI7vOtYmEYVJgDmm1I6KJL53d9TOk902JUZyIcmI
	 OgjuIJTezQNhpFHSaf/LwlmLwoeQ4x+byxbUoNkE9ShcA+Mf0HNcJhWmsgXBn8+63W
	 ZkEM24QmHg7IXLwkaI7TVEJwoP8ssWBn3cIr8QAjTZQFMPsEPZXMdbFAkTNFjo76Ip
	 F92Q3R8nUK50Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C55A560708;
	Sat, 12 Dec 2026 08:19:15 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 905841BF
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 08:19:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 766AD40C1F
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 08:19:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oN5j2HiIzNHc for <intel-wired-lan@lists.osuosl.org>;
 Sat, 12 Dec 2026 08:19:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5CF5B40C1D
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=UuN4ngxf
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5CF5B40C1D
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 08:19:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id DC2D261119;
 Sat, 12 Dec 2026 08:19:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 803CF1F00936;
 Sat, 12 Dec 2026 08:19:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797063550;
 bh=eyEa0SznOCsd7nuyLoyipYP86bv9wjCHCGomau6QTM4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=UuN4ngxfC/MdC+StYyardvCTTPoNwlk9bLSuE6fXn4t/ketABEAKINfuK5vZIpK/B
 3b14RSKVNXQNixxQ2y/yY0UpJQ7BmshRStGu/WokG8oUGuEJbxzevSrVjiAENKM7aK
 OdggOVV9Ed7iA1kh3mJDcQAPP5K8FPn57kF8BQu/jx7jn5v6OjLJc6QHDVwjkO+1Ii
 sySJgR8cPCm9fUQxyrxcTqBrf/V69QvH1Oe1Om3hwlGUgx45R4TISde2MYT4OtnMi4
 0rwhzwHyjqIHJiaGrr6qJpXQcP9NOxkN9DfXsZZeXW4h3UPZbiyysZihFq6mRcmLKs
 4a4CuoHfK4hqQ==
Message-ID: <sashiko-outbox-265205@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next v2 2/2] igb: report the requested pause
 settings when pause autoneg is on
To: "Maxime Chevallier" <maxime.chevallier@bootlin.com>
Cc: intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261211081844.185011-3-maxime.chevallier@bootlin.com>
References: <20261211081844.185011-1-maxime.chevallier@bootlin.com>
 <20261211081844.185011-3-maxime.chevallier@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 08:19:10 +0000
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
- [Medium] igb: igb_get_pauseparam() misreports unresolved
  e1000_fc_default on SerDes
--

commit 6ec1feefadc4c2e1afc86192ecfa60ddfc8adb43
Author: Maxime Chevallier <maxime.chevallier@bootlin.com>

igb: report the requested pause settings when pause autoneg is on

This commit changes igb_get_pauseparam() to report hw->fc.requested_mode
instead of hw->fc.current_mode when flow control autonegotiation is enabled.

> diff --git a/drivers/net/ethernet/intel/igb/igb_ethtool.c b/drivers/net/e=
thernet/intel/igb/igb_ethtool.c
> index b1d991f1d1020..8f8c5354919c4 100644
> --- a/drivers/net/ethernet/intel/igb/igb_ethtool.c
> +++ b/drivers/net/ethernet/intel/igb/igb_ethtool.c
> @@ -377,15 +377,21 @@ static void igb_get_pauseparam(struct net_device *n=
etdev,
>  {
>  	struct igb_adapter *adapter =3D netdev_priv(netdev);
>  	struct e1000_hw *hw =3D &adapter->hw;
> +	enum e1000_fc_mode mode;
> =20
>  	pause->autoneg =3D
>  		(adapter->fc_autoneg ? AUTONEG_ENABLE : AUTONEG_DISABLE);
> =20
> -	if (hw->fc.current_mode =3D=3D e1000_fc_rx_pause)
> +	if (adapter->fc_autoneg)
> +		mode =3D hw->fc.requested_mode;
> +	else
> +		mode =3D hw->fc.current_mode;
> +
> +	if (mode =3D=3D e1000_fc_rx_pause)
>  		pause->rx_pause =3D 1;
> -	else if (hw->fc.current_mode =3D=3D e1000_fc_tx_pause)
> +	else if (mode =3D=3D e1000_fc_tx_pause)
>  		pause->tx_pause =3D 1;
> -	else if (hw->fc.current_mode =3D=3D e1000_fc_full) {
> +	else if (mode =3D=3D e1000_fc_full) {
>  		pause->rx_pause =3D 1;
>  		pause->tx_pause =3D 1;
>  	}

[Severity: Medium]
Can this misreport pause settings when hw->fc.requested_mode is still
e1000_fc_default?

igb_probe() sets hw->fc.requested_mode to e1000_fc_default, and an early
return on igb_check_reset_block(hw) in igb_setup_link() leaves it there.
On internal SerDes adapters, igb_config_fc_after_link_up() still updates
hw->fc.current_mode from autonegotiation and applies it to the hardware.

Because none of the mode checks match e1000_fc_default, igb_get_pauseparam()
then reports rx_pause =3D 0 and tx_pause =3D 0 while pause is active.  A la=
ter
ethnl_set_pause() call to disable pause (rx off tx off with autoneg on) then
sees no change and skips igb_set_pauseparam().

Falling back to hw->fc.current_mode when hw->fc.requested_mode is
e1000_fc_default would avoid this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211081844.1850=
11-1-maxime.chevallier@bootlin.com?part=3D2
