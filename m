Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4C7E606A69A
	for <intel-wired-lan@archiver.kernel.org>; Tue,  8 Dec 2026 00:23:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=ymY73YBc
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id BEEEA60727;
	Tue,  8 Dec 2026 00:23:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rs-peUxj_pDM; Tue,  8 Dec 2026 00:23:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C090C60762
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796689412;
	b=X/hwKyzPZqu+aNL9TNTJcH0Fg0j/m/QSRYv9C48nkLOTWCWDpm5kY4dKYbylb7Vdl/Gj
	 KPgzkCD/zRu+iW6EaP5WqIzUFx3h61sJrenZrMviAKoewX8Qg81MYqcFv1OhNeEaE3uoh
	 Nxuav045ffKok0PBEo+OnPMgpnzf36+RLshBNoAFH2qqxYj9b3Bpf21XsTjgAOfuXv0pP
	 JH0JZIBW3zgCI5xnoogI0sIm6v+NkkwdSOoLRAVah6pbimzzhXwpyO/qR/qwWUG4PWGju
	 0WiHDWH8LR1VArcyoYFUqnH4HMzUdwtXlbGPohM5hl2TC870a4bm6GknNISPohFOhvQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796689412;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=ydVveT/QE5E15AuZHenYtPeL7ppfl5GILLUHUmxM4gA=;
	b=ik3Ur9NYO2GbNqV60S9e1BoK/0JiwPwA+ShuOeFL5x08a1h2+7GMMEGhfYWx4HmLuNHR
	 M/rCCRUaGZh2vnaX2GYB6uFoANG4e1Biomk0z2+xNpGpQjhV7/iGc22/YH6EjRc1hrscW
	 W7Vr/xsuhyHIxJk+etvlO8N/0KZpa79ESxnfRpI2wgSUru/N4HkA28qvaQGPd5aLpN6Lo
	 9PqdCFEHDh9tpX9xhHrlj+ideFgupy28wwwTFv6rIDA63sdkJyOGxsMN43SE8eBlHSk+u
	 cfJ7RYeofdv4R9Od+6siZfbFq581q+zcxBTvK6DIjD8xHCTxSsgmXr167msVsvjb9fw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796689412;
	bh=ydVveT/QE5E15AuZHenYtPeL7ppfl5GILLUHUmxM4gA=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=ymY73YBcFz26F30/0sYv9N3gwNxRMGv5LzMSuKpOxCijVhC23/9gKPfKPQa9AL1B9
	 m8+91P8PQTDnbGti3SWED1fzr1xRhJPAnWsFXwsc02c7ZXuipVt3Cv63IGcjA2Eb7H
	 VZOO8viqI2HCqeiBDVE/zeHsLjsHHMaOdzsHnIBERJA28bSzaDhc9noI7wxjtl7HwO
	 bfVmfd/8YEilertHCHos8mp7Ni80FpsxlK9BoFumjAg1NaG5fdAff24F0lzUkH8vFg
	 3UU9phl+kkuQHEJ41B0avmwf5ZoU/Rtt9eh9ki0WsEBQEqd8s3ImbCkyR9iPPNOI5Y
	 SfpaMV+OPOpNA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C090C60762;
	Tue,  8 Dec 2026 00:23:32 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 16BF849E
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 00:23:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 08B2D40641
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 00:23:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mEFN6irdrVfj for <intel-wired-lan@lists.osuosl.org>;
 Tue,  8 Dec 2026 00:23:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A9FC34062E
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=209.85.222.174
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=209.85.222.174;
 helo=mail-qk1-f174.google.com; envelope-from=jttelaak04@gmail.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=telaak.dev
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com
 [209.85.222.174])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A9FC34062E
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 00:23:30 +0000 (UTC)
Received: by mail-qk1-f174.google.com with SMTP id
 af79cd13be357-943e8d35f74so368501085a.0
 for <intel-wired-lan@lists.osuosl.org>; Mon, 07 Dec 2026 16:23:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796689409; x=1797294209;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=ydVveT/QE5E15AuZHenYtPeL7ppfl5GILLUHUmxM4gA=;
 b=VB14vhbs3pV6kzgMoiBxaPnVk6QMwo8xAPLREeQX/vGLsVh+uvUk7wJAU1mlbgGURJ
 pjOjErtm4TlaUN78RPzYFGR6EfnrxB78W7VncNWK/SzcmhNgsUegRYDSg2pVdq6E7AXB
 pCShqWMwpdM7N3ytXXmbNCQNLCwzJdVJcgwY8j8ro1WJU4zIbZyar2Nh3y9b0CczojaM
 D92+xbzIynLiRfTiMQgFLi9Raa49+S/SZXBxzFEUtQs+cPS0HMwqb5Y1WnfS8a4fSunZ
 Py0tYqIZzzT27BJhYGBddEWjf08A1zrGvyo/sG9fZlWEmYSpA3JUFXB4R79Nc4U6jB5O
 o5zg==
X-Gm-Message-State: APuU4Z96J0UhlYQldEbNJFMvOOWVjnFSl+b63OMjFkfqCI1ekNx7RPit
 Xl3soBqjKC26JW1mzIvgbxlvaeLwRjO2Ol+Co1+DOKmzAZ4tKIKMxc46
X-Gm-Gg: AZFdTZcvXvBOlaCqWAz4IAoHfrxnwdZR5/x6q5T3nhKU/iQbj4Xl276NyJZZTL09MIM
 pzczqrjSJbmqX/Exlaa/8frmbPSvsLPYiHV+sR2LEnNQlxO9lyAqrLdP8vX4npkt83lfjanIw7O
 YfvvtkUWGScyLU2vwbJsog1Hezpko2SBbPUKMiNip/bnuQfahh/fOdKn4MZ4Y0hltyXsO06554H
 KJuqySIYO++O46xefWWMeLBW492guaTPklbYDBQUFdVHe5hipr+MD6tIxZET9/aVOwJ0Rugbvg9
 t8M+BKKsQzJx0Ks+c/Shc5lRTV1T37MosyR4XtOrzC4Jczk11EMDbMh+CV63saDmShElvKtv8tN
 s+3btPcm008CZS9expFDtAEVXFX8m5PzTMywaxDD2bVTAszxvawCfc0ikF1hxUcz1dvllJrKBwQ
 0tG5UioJRhDMKmmhyJHKzPaXY582nZ4pxiaaSjcHlMIXH6fHBN1Zu+WI63Bo+c3HP2E7Ztq5IR3
 VB5rCkvDvslTRaH/ZO9yN66OpKls1o2ZHeWB2udzDfiS65unn/FYOZij7am51hleZ3XmJ/CuN55
 XsAm4E8z+P93zR+vyP3HOnHp6Tsf5EASZjGDXRvkrKhx/MECskbY31I+f0MEN3Wer8V7vnc2/kd
 675W0tQpahpXfra54RxG33JUWSQM/yY6V45SIfsq1neiQAg4uyazqsHoqg9n5s66ypYK+LtRCpF
 xua8QmReZAC4HBEa/BrjdL6h4=
X-Received: by 2002:a05:620a:4606:b0:949:a254:706a with SMTP id
 af79cd13be357-94a827d7337mr2046744685a.14.1796689408709; 
 Mon, 07 Dec 2026 16:23:28 -0800 (PST)
Received: from
 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa
 ([71.68.170.161]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94a7f4b93efsm1046287685a.20.2026.12.07.16.23.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 16:23:28 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Subject: [PATCH iwl-next v3 0/4] e1000: phylink for the Intel CE4100 GbE
Date: Mon, 07 Dec 2026 19:23:19 -0500
Message-Id: <20261207-e1000-phylink-v3-0-c9976c2047b7@telaak.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/12NQQ6CMBBFr0K6tmamhKa48h7GRSlTqRAgFCuEc
 HehbpTlz8x7b2GeBkeeXZKFDRScd127jfSUMFPp9kHcldtmAoRERMkJAYD31dy4tuZ5mRljclV
 om7ON6Qeyboq+G3Pvhrc0jez+vfhX8SQz7rr9t3J+7IY5pgNGIlYE4KESkAMXSNKiUSg1XEdqt
 K7PJYUoD+IXT4+42HDQyirIMEtl+oev6/oBvR2TFAYBAAA=
X-Change-ID: 20261116-e1000-phylink-9d5ccc98baf9
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Joseph Telaak <joseph@telaak.dev>
X-Mailer: b4 0.16.0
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The GbE of the Intel CE4100 family (PCI 8086:2e6e) has an RGMII
interface, which can also run as RMII, and its own MDIO controller.
e1000 only handles a PHY it drives itself, so a MAC wired straight to a
switch port fails to probe, and a PHY on the bus never gets its own
driver.

This series lets the device tree describe the link. Patch 1 documents
the node, patch 2 hands a fixed link to phylink, patch 3 registers the
MAC's MDIO bus and attaches a PHY through phylink, and patch 4 disables
EEE, which the MAC cannot do. Without these properties the link is
handled as before; E1000 now selects PHYLINK.

Tested on two CE5300 boards, on a backport to 7.3: one with an RTL8211E
(1G and 100M, MTU changes, ifdown/ifup, VLAN filter and offload changes,
pause, autoneg restart, PHY LEDs offloaded to the netdev trigger), and
one wired to a BCM53125 switch with a fixed link (1G through the switch,
STP). v3 ran again on both with lockdep and CONFIG_DEBUG_ATOMIC_SLEEP,
without warnings: the same tests (VLAN changes on the switch board
only), MTU changes while the PHY was read over MDIO or renegotiated the
link, and three suspend/resume cycles through pm_test (devices), after
each of which the link came back. SIOCGMIIREG for register 32 now fails
with -EINVAL. Wake-on-LAN can't be enabled on these boards, as the PCI
function can't wake the system, so suspend with WoL and PCI error
recovery were not tested.

---
Changes in v3:
- 1/4: dropped "managed: false" (Krzysztof).
- 2/4: suspend, resume and PCI error resume check netif_running() and
  call phylink under one rtnl_lock() (Sashiko). phylink is stopped on
  suspend whatever the WoL setting, so a PHY's state machine doesn't
  poll MDIO in D3hot (Sashiko). phylink_up uses READ_ONCE() and
  WRITE_ONCE() (Sashiko). A failed phylink setup no longer pulses the
  PHY reset (Sashiko). open() leaves the carrier to phylink_start()
  (Maxime).
- 3/4: the MDIO accessors refuse register numbers above 31 (Sashiko). A
  failed MDIO bus registration doesn't pulse the PHY reset either.
  Resume initializes the PHY again before phylink resumes. An mdio node
  without phylink is still refused: e1000's own PHY code scans and
  resets the PHY, so the bus would have two owners.
- Link to v2: https://patch.msgid.link/20261203-e1000-phylink-v2-0-0a8f80515363@telaak.dev

Changes in v2:
- 1/4: phy-handle and mdio no longer depend on each other, and phy-mode
  also lists rmii, which the MAC has. The driver still refuses rmii with
  a phy-handle or a fixed-link, and an mdio node without either. The
  fixed-link example says the switch adds the RGMII delays (Andrew).
- 2/4: dropped the bool in struct e1000_hw that duplicated the phylink
  pointer (Maxime). phylink is destroyed after the PHY reset in remove()
  and the probe error path. The phy-mode error no longer names phylink
  (Maxime). Probe drops the carrier before registering the netdev.
  e1000_down() clears TCTL_EN under phylink_lock, and a link-up during
  a reset no longer enables TX again (Sashiko).
- 3/4: the MDIO bus is registered for an mdio node with a fixed-link
  too, and the phy-handle can point to any bus (Maxime, Andrew). An mdio
  node with neither is refused, since e1000's own PHY code would drive
  the bus too. phylink is set up before the bus.
- Link to v1: https://patch.msgid.link/20261201-e1000-phylink-v1-0-21e6f1c816a0@telaak.dev

---
Joseph Telaak (4):
      dt-bindings: net: add the Intel CE4100 GbE
      e1000: use phylink for a CE4100 fixed link
      e1000: attach a CE4100 PHY through phylink
      e1000: disable EEE on a CE4100 PHY under phylink

 .../devicetree/bindings/net/intel,ce4100-gbe.yaml  |  90 +++++
 MAINTAINERS                                        |   1 +
 drivers/net/ethernet/intel/Kconfig                 |   1 +
 drivers/net/ethernet/intel/e1000/e1000.h           |  17 +
 drivers/net/ethernet/intel/e1000/e1000_ethtool.c   |  36 ++
 drivers/net/ethernet/intel/e1000/e1000_hw.c        | 141 +++++++-
 drivers/net/ethernet/intel/e1000/e1000_hw.h        |   6 +
 drivers/net/ethernet/intel/e1000/e1000_main.c      | 369 ++++++++++++++++++++-
 8 files changed, 641 insertions(+), 20 deletions(-)
---
base-commit: 2c78a44e7cc8b2a45634d0979d8472d55fc8dc3f
change-id: 20261116-e1000-phylink-9d5ccc98baf9

Best regards,
--  
Joseph Telaak <joseph@telaak.dev>

