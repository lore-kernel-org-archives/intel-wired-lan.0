Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A8E8606A330
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 14:07:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Nq7nf0ws;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aGQskRx4
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 46FF280D59;
	Thu, 10 Dec 2026 14:07:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oviz_1mQJTEw; Thu, 10 Dec 2026 14:07:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8DEB480D7C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796911655;
	b=kzZu/fb/lc5npHB1s6Y3xeOmvICbk3COsy7MdE+h2B1qJvmR1IxPHO4ELRRUgou40Zsb
	 i8IixQ1XZRNumU6AOk4dFaoXD2EfcKW2TClfY2TJUkHXNRCXcbfY4i/E74f+8DRktCFK1
	 QMpz1pPmQ70CsBzLqacxgdadYQ0QsGF/6BMZw8s0mBbkc0+bZeA3kbGJvGBPd6YxDLa2i
	 oMmqqLE5qcnVtY8yGxmwAcvDS4qThfYTII8PHKGBxvsbC8Tha7UudUUEY9QdtPEfNjFY5
	 ezPlTBzE9hrrG3hEiqEZu9CDmg7rk3q81ubXMAth4w+9dqC6WDJhhk8sULpLbh9Ebrw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796911655;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=D+FqbzJGgHv0DxjQHocKEXIMxoETjNwGof7wrKzcNtk=;
	b=KXEaaPzgyltlDVslIFkfvIKFzoKe1s8B9/IbEEerszfZ5PQ7i6+tmG9nDSDFp+Rhp473
	 AClTyR4T6QkroDPFA/Zrw18JEsS5K62p0eG03jMAz6t3O/u9JsZN8P8fxOLR4wuvBoMoI
	 Z4VZ9mafJkfNUo37KIvq8fY40N/eNdqxPnX9WfrNO3tierUgERMT1/Lz686HkMP6HuwGi
	 SKBmRQVhMOqmDnsw751BYrKSzKUHJVgw2Gzvx5jXTH4iOGgnTJ1hbsF0z9U+P63i1STIj
	 vQDu0MR5N2s7rPzaQN6rbh5/4795cKUlDQKesIlu990KmpbJ20jyC6r61pd0SDmKM0Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796911655;
	bh=D+FqbzJGgHv0DxjQHocKEXIMxoETjNwGof7wrKzcNtk=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=Nq7nf0wsqACzVHXs9pTJjrKVqkL673Z+5NWJWWFrgY8Ff/kiTRWpQfv5ypPus1sIX
	 e0PB6R7rS2Fni5+Nbde7hN9atDkyiPWfZ5yMGNeddCFZHxfYIuOGPtSrDEVkhUQE+f
	 pBFnLvN9nvxnwVM3Y46M5lUTi5k9yUA8/sjyMBTAG5faXWwc3GiKFLvq7GVb7gyCzG
	 f4ioToL+iWfEwAUB+QAs3u/975FM7JwVBLC8zp5hyWzAYU9sJhYSPr24EqwabneYmN
	 YDVRR/tFceTrNjXup0UuyFRzH4f1aMhgtMFTHfywHsirAiRuNf+evP0lRLHxnwQC83
	 9GvyqwBAFNmtA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8DEB480D7C;
	Thu, 10 Dec 2026 14:07:35 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 741D42FF
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 14:07:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5A03740119
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 14:07:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tip8FnQ0jMJJ for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 14:07:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 60416400FF
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=aGQskRx4
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 60416400FF
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 14:07:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2B897628D6;
 Thu, 10 Dec 2026 14:07:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4FDE1F0092B;
 Thu, 10 Dec 2026 14:07:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796911650;
 bh=D+FqbzJGgHv0DxjQHocKEXIMxoETjNwGof7wrKzcNtk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=aGQskRx4tDtJgbGhyLOYSmMkvtVDPLi8F+a3QZcmA+KqJ44dx2305IaV0VxCUkApj
 nG48WNOhvXzZm0oEkMbJQwEw3DjkbiJKShSO3c12ghU/2aOAj2a6DeHvfXhEghauzb
 GyZk4x1SVgCArhf4Kk5p+O9y1eUNiTvISlHYzSuCJMVibcAysw041O6py0gU4VEyCc
 RWugUx72ijrE5LP0NxgH8PgHxmbDFaVue4yfyNALKTkRN5vDRiDXvwK/rsZZ4Gajyv
 EhlaQ9h7/YMXve63uC4Hc4pF5/l2+QLkwjPgbMEmWQs6knpUWeYJlJjr9Z663HCI9N
 yf/Fl+IxwZbow==
Message-ID: <sashiko-outbox-261237@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-net] ixgbe: report active DA cables as direct attach
 in ethtool
To: "Alex Guo" <alexguo1023@gmail.com>
Cc: intel-wired-lan@lists.osuosl.org
In-Reply-To: <179682523132.1752600.56310336593378823@gmail.com>
References: <179682523132.1752600.56310336593378823@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 14:07:30 +0000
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
- [Medium] ixgbe: missing active SFP+ PHY types in
  ixgbe_get_link_ksettings()
--

commit 84a6285f46491879a075a9edca5154c68ef23e12
Author: Alex Guo <alexguo1023@gmail.com>

ixgbe: report active DA cables as direct attach in ethtool

This commit adds ixgbe_sfp_type_da_act_lmt_core0 and
ixgbe_sfp_type_da_act_lmt_core1 to the sfp_type switch in
ixgbe_get_link_ksettings() so active direct attach cables report PORT_DA
instead of PORT_OTHER.

> diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c b/drivers/n=
et/ethernet/intel/ixgbe/ixgbe_ethtool.c
> index a0fb51ea3e0ff..06392ed66656c 100644
> --- a/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c
> +++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c
> @@ -336,6 +336,8 @@ static int ixgbe_get_link_ksettings(struct net_device=
 *netdev,
>  		case ixgbe_sfp_type_da_cu:
>  		case ixgbe_sfp_type_da_cu_core0:
>  		case ixgbe_sfp_type_da_cu_core1:
> +		case ixgbe_sfp_type_da_act_lmt_core0:
> +		case ixgbe_sfp_type_da_act_lmt_core1:
>  			ethtool_link_ksettings_add_link_mode(cmd, supported,
>  							     FIBRE);
>  			ethtool_link_ksettings_add_link_mode(cmd, advertising,

[Severity: Medium]
Can active SFP+ DA cables actually reach these new cases?

In ixgbe_identify_sfp_module_generic(), active SFP+ DA cables set
hw->phy.type to ixgbe_phy_sfp_ftl_active for Finisar modules and
ixgbe_phy_sfp_active_unknown for generic third-party vendors.  The outer
switch on adapter->hw.phy.type in ixgbe_get_link_ksettings() omits both
values, so those cables bypass the inner sfp_type switch, hit the outer
default branch, and still report PORT_OTHER.

Adding ixgbe_phy_sfp_ftl_active and ixgbe_phy_sfp_active_unknown to the
outer switch would let those cables reach the PORT_DA cases.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179682523132.175260=
0.56310336593378823@gmail.com?part=3D1
