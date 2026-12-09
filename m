Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31C00606A32D
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 12:11:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=dbfgQMAs;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JzCGXv7S
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 108D6404A8;
	Wed,  9 Dec 2026 12:11:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5n8Skbe59dnt; Wed,  9 Dec 2026 12:11:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2224F404EE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796818292;
	b=PG9XyWe+6JDPkvVtp6qV21voWCMZwe7ltoKjc1i2YfnK9iz1JFBD1FEAeekCJMPux8gk
	 5Xr6Uj14jcdkanh/5z1zz8NYYS++G6pXFXZjmqdr3VVk9OpZAEL0wXHiRRE79g0BwM1h1
	 RruRZySscz1DUZjjnDUEICQhUYzIucXDCJtw2RFgm2V1YZiA63WB6SU1EZEPDRElFAsP+
	 teyQy0lpO48pjg5KB7prxQL5dAyvAFWErvLP+Oga1dyUsLl70adxWSmMLzbw1Jvb4JtGn
	 JZUkHbQbwNGRmeHeUTCMxHJQW9dJwJcIG2JkxcakFFm7s25yP2CTlFtMoTjR/FrGhww==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796818292;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=X7+AiHYSuMzlYLz9k6iQsDuQsQG5eAua1LAWUp/ThvY=;
	b=U//ucoX1BwyvuKj93bs5MpmQomO+Cxwd7OQbkzXnPR78h8mfek9+/74+4z/8AfmoCPBr
	 By7JJL7rbFh+9e35AqMFyE7J3Lu9AXl5cAgL38SZ0NZuC0jlPh+Clj9l0DnCKVeWrmtmg
	 oh2gH4RQIHYXQFeTCVbMiwIFB7YqUzXOxzWC5ZDmVFN5/ZZXeyitWX6Acr4SimI3qve4h
	 7aLafaelWdpoM4IiKYzRV8kp3PFRjWQ8tIiePqV6Lb3hhtiaDmHVzUMlOhe/xvwCdmZe7
	 XWKDsHvrHxiUE3d4GP1+TGlxRQCzToaYPmQ+77LBV368SCdKztLwWeYBrTu9c1nIP2Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796818292;
	bh=X7+AiHYSuMzlYLz9k6iQsDuQsQG5eAua1LAWUp/ThvY=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=dbfgQMAsOBFoRd53Ma5q2w5bN0EfDAqU7lmM6R3MOEsEb3Tb9MZgsjhFK4SpkakR5
	 QF89LZF4+zGgcUOGsIinHIeappiRRuZnGpd6wJm3yeApV++5zIe0N/4K+gm8QfhD/H
	 iRqcUqyzGOk2zIvNuMxsN2E6PMknSgff8vOMOgk5Y/nzle8D63V/KGHPVZ+NQIuFVK
	 egOntQZTVczvZMWJuF8KfJuXX5ekvc/rqoP/f8SSwO7jYp6iCNFIbUzwcxlJ5xh6N5
	 v59fHqH5T+uySK8ZZKxO2pe4g3MzXNKLvmWi/eAaHYoclI/1FrNxlcyGtqC2Hx0WEG
	 Noz2ZX6UBqIeQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2224F404EE;
	Wed,  9 Dec 2026 12:11:32 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 3709D4DD
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 12:11:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 28D2D6085A
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 12:11:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9aYaoHWhefpq for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 12:11:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1EFB7607C5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=JzCGXv7S
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 1EFB7607C5
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 12:11:28 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D022360F3E;
 Wed,  9 Dec 2026 12:11:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 760641F00A04;
 Wed,  9 Dec 2026 12:11:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796818287;
 bh=X7+AiHYSuMzlYLz9k6iQsDuQsQG5eAua1LAWUp/ThvY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=JzCGXv7SRMKeezlvSQZxM1MJkhHcq/DH9tFx+sAmh7CEopIIWabQVHQwgdpodcazN
 sLQNB30qx4xwKXOHbGAW3t+LGqr/r1dotAhKW4SoApr4E+ro+trfiNJ4Imms36a/4Q
 7nFoe+60xbE4VD6tgh4LHWTefte4BXt5TU3/H3vbuN75XEgHvgyknTQPQ6PWdEnrXP
 taW7/HGUhQ0v1czTtsM36ymyKlksvpWAIugL7YCtTWyaG+1xtUKIkSut5x2Euvg+ha
 TzEUZevXK5AwhtBX0dqlJpNY4seJtRKmp8kiTFbbbTLGP9T5+5G/bocymgc9+C6+Ko
 0f/NNgHjAbYng==
Message-ID: <sashiko-outbox-258698@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v2 10/11] selftests: xsk: add USO cases
To: "Magnus Karlsson" <magnus.karlsson@intel.com>
Cc: intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261208120959.1194255-11-magnus.karlsson@intel.com>
References: <20261208120959.1194255-1-magnus.karlsson@intel.com>
 <20261208120959.1194255-11-magnus.karlsson@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 12:11:19 +0000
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
- [Low] selftests: xsk: _setup_uso() checks capabilities after
  _setup_nic() mutations
--

commit 25a3fdd56d0e3e7665076219e63cde7c083c854f
Author: Magnus Karlsson <magnus.karlsson@intel.com>

selftests: xsk: add USO cases

This commit adds the USO and USO_MULTI_BUFF test cases to test_xsk.c and
updates xsk.py to skip them when USO capabilities are missing and to disable
UDP GRO on the remote interface.

> diff --git a/tools/testing/selftests/drivers/net/xsk.py b/tools/testing/s=
elftests/drivers/net/xsk.py
> index c24d30f77f433..3e0c78182ccd2 100755
> --- a/tools/testing/selftests/drivers/net/xsk.py
> +++ b/tools/testing/selftests/drivers/net/xsk.py

[ ... ]

> @@ -281,6 +294,23 @@ def _setup_nic(cfg, case, udp_port, ctrl_port):
>      return queue, _max_skb_frags() + 1
> =20
> =20
> +def _setup_uso(cfg, case):
> +    """Skip a USO case that the DUT cannot run, and turn UDP GRO off on =
the
> +    remote interface until the case ends."""
> +    feat =3D ethtool(f"-k {cfg.ifname}", json=3DTrue)[0]
> +    if not feat.get("tx-udp-segmentation", {}).get("active"):
> +        raise KsftSkipEx(f"tx-udp-segmentation is off on {cfg.ifname}")
> +    if case.mode =3D=3D "zc":
> +        dev =3D cfg.netnl.dev_get({"ifindex": cfg.ifindex})
> +        if "tx-uso-zc" not in dev.get("xsk-features", []):
> +            raise KsftSkipEx(f"{cfg.ifname} does not report tx-uso-zc")
> +
> +    feat =3D ethtool(f"-k {cfg.remote_ifname}", json=3DTrue, host=3Dcfg.=
remote)[0]
> +    set_ethtool_feat(cfg.remote_ifname, feat,
> +                     {name: False for name in UDP_GRO_FEATURES if name i=
n feat},
> +                     host=3Dcfg.remote)
> +
> +
>  def _next_hop_mac(cfg, addr, peer_mac, ifname, host=3DNone):
>      """Return the MAC address that host sends packets for addr to: peer_=
mac
>      if addr is on link, else the MAC address of the gateway."""

[ ... ]

> @@ -378,6 +408,8 @@ def _test(cfg, case, busy_poll):
>      else:
>          timeout, xsk_timeout =3D NIC_CASE_TIMEOUT, NIC_XSK_TIMEOUT
>          queue, max_frags =3D _setup_nic(cfg, case, udp_port, ctrl_port)
> +        if case.name.startswith(USO_PREFIX):
> +            _setup_uso(cfg, case)

[Severity: Low]
Should the read-only capability checks in _setup_uso() run before
_setup_nic()?

When a NIC lacks tx-uso-zc or tx-udp-segmentation, _setup_nic() still
enables ntuple-filters on both hosts, rewrites the RSS table, installs
steering rules, and tears them down before _setup_uso() skips the case.
Toggling ntuple-filters can reset the NIC on every skipped USO case.

Running those capability checks before _setup_nic() would avoid
reconfiguring the NICs for skipped cases, leaving only the remote UDP GRO
change for after the checks pass.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208120959.1194=
255-1-magnus.karlsson@intel.com?part=3D10
