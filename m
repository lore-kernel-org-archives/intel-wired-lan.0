Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18C88606A689
	for <intel-wired-lan@archiver.kernel.org>; Wed, 16 Dec 2026 07:22:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=dfKri8Q7
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E4D7740E94;
	Wed, 16 Dec 2026 07:22:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OCnpKFIO7vfj; Wed, 16 Dec 2026 07:22:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D69CA40E99
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797405750;
	b=AtcWBgeezYBrV+h8OFlFn6iFbm7ud767tBfLrK0muslL7bBfOr5isv/W6ClUieG1DivD
	 GP8nbXhjuLtMfvPyh0mUk7f+uTBClJNNQvgvrjkdgxnYUbEzuDlDIuxf0CGRimSXd0mzw
	 BTob/KvluttKGld4JKherKrtnUwLDEERuraUHok1Ac6KBbw26BYqzDnEItlq5pMfLQVlt
	 CFhGgWvW522pMiVv7AUhjs/hKCrmWf+76Mc1J4hraDvca1NopqB5x/3Nke6LW5iydYLk9
	 /lEQrY+cGj/ikPO9RAAetRTRgmV8+w4AQIwzSHihDeLDd3WDDhAzuLTSg4YaDSj66SQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797405750;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=KtMFsiYa4uL84cWcTJOKREX9ox/NyMQv2mJ4Sh0TH7E=;
	b=fzyC7vx27vvVpU9jNDwLvJDYWA1t5bEdPJuzgcWrdBTYws/uWY97csxdGYzPH+k8AGji
	 IYHIOt5QrVpfovz/LkgkIuGGtxTIhhLtYqG+2ZGjw4TTnwb1roBs6A+pIDAJ+ybeWqzLw
	 pJERGR5Fj0XJBeAp7lIGRvkQUnbtdv0Vwt3M9O1l34CuN/sO0bgbRO740mWLr7sKzhVtk
	 j/wNwAl6PI6jRAtWCLh6u4k/eAwF86Yy/8Ccyqb5YByH8d9rhdBIyB0KLBabfHP7oTjoX
	 tMN1OHMjkppsf3rUlk3G+1qpYt+yLdaae3sWzDCkoXNWi2t7HLn9bnPoZXMo/USoxeQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797405750;
	bh=KtMFsiYa4uL84cWcTJOKREX9ox/NyMQv2mJ4Sh0TH7E=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=dfKri8Q7Q60cRT1UKuCQaS20QrPN3cnlEK0HOjdzRo/cl18uCPVPzecn0PyhOHMUt
	 sSBbYiSPngO0GC2HQ/58q0a1zKyZgeehlsjLOGxrKLxKmBbnFw63tm9mH5xoyD4cZw
	 nxjoY2ZROH3Wt+BjLFGgEOT1kf6VmQqnOyIN5nSwXNyC/XSDSrUmu2B2KNQfqQhOVC
	 K51lKoH5zeYcGtUSJzgObOl0WKR7wg983rnmcvjUSWpxcHA7sabKSBmWHRZp/5sjTO
	 Xm6lMVjbWoZ+L0X2CppyNrmTX2x6aoKeYUMNFqGDovHHemuBqWCmmslTrvv1cR9fT9
	 uMMaE1jTPLqNA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D69CA40E99;
	Wed, 16 Dec 2026 07:22:30 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id CFA63F3
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 07:22:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id ABF9581E9B
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 07:22:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id m78WjZXvKpUL for <intel-wired-lan@lists.osuosl.org>;
 Wed, 16 Dec 2026 07:22:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 658D58186B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=209.85.219.52
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=209.85.219.52;
 helo=mail-qv1-f52.google.com; envelope-from=jttelaak04@gmail.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=none (p=none dis=none) header.from=telaak.dev
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com
 [209.85.219.52])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 658D58186B
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 07:22:26 +0000 (UTC)
Received: by mail-qv1-f52.google.com with SMTP id
 6a1803df08f44-921e7e4b493so17483816d6.1
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 23:22:26 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797405746; x=1798010546;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=KtMFsiYa4uL84cWcTJOKREX9ox/NyMQv2mJ4Sh0TH7E=;
 b=cq0EzzXIJTMlF4+xdufMfN2Up8hEmXABpxp/oeahY80b5tYShSoSXfFASZCQxgWQhQ
 eGKVPBY1IwN5UYxHCdYccJBO2O8QHeRWhxcWchzdv11WJOlAZPfK6brxCajNzJ73Ns2F
 D/Sh1mFvYEt1maojZaraXQeAVmCWBwUtc3DAJynIwm58muEZjnoUPW15JLGZY8Jh3ltA
 YSX9sbgwPcD54NW93KesBNrkNAynEn+MIYAfvl5uttMDVWpFswQlAMwZbVp9/aYPtznS
 ZWllA0FYEdRexVjAC5lBpkaQxbNiJan9euc++rEPh9z9ixjMBR7abXEDuX66iLEUuVCs
 VPEg==
X-Gm-Message-State: AB4q+uE+MX+O8OVpE+bEvQ1ELDpFcs2NJL6bupB+2hJTEjGq/+zfQN0o
 9x721InoNx3zSAhiBZOcv5G4ewY6dv51SD2RiGHfzhDxHAdD0T1Me8F+
X-Gm-Gg: AZFdTZcz8N5U3H6KxZ8Ez50UvU2RcM+A9DsOnMKF29Zv1gonH+DI2YZZuAawK6Tpq/j
 RMXB8v9fGFZKurlS703mMH+7V/uI4NMHeg481rWw2enzIzxmQBjUiKJPiqhW0PXLkBSFw03OVoI
 LxawuAvhDN0HKYhsif9d4dRPN2KwRqJXosooLEBVog33ebJdXJDQxvmTLy/C99GgCIacva23F/I
 oSKbGJueTf+4SAQC0lg+RNc8rjx2V/4gy62OUCpJRLt9QH2ZWFLZ+Q6sVe33gJVuWIGlyd432eI
 /UODewn2L6GIRdp/+ounaGHuwH4ARn0jbotgclCeEzq51vB+NfvUJKIXG1cIfJ6L0oBbRo5GP4v
 V+G0eZN2rm310wZiuS/rAI9LC5MN6YRhWe16DHKK1zvcU6LEQ8pP4r/AMG1sjzHSuuUlOhebpla
 1UsO94Dd/wfoO5wsSi8WjA/w9wCNRo6fgXqG8FyS3xluqtcnxoB5bc/BS0YQycW2OKq/UovJX8h
 ZSjnm8cFHAKhrFQLHzjyuRjTjEXh2dmxbBTMf08yfUzo2wUVeJVUirskvJzZPm63NjzlSVxIDSL
 +6S9OK66Ihl8jAgrO/NmNLizsNXwwekMTOztfLg5IBpwVTQOHV1yhWqesDUSwBZ1Ay+7Vd6X70w
 L4Hq894LJW+VSSaDUey/5WFJhtsmNDx+/O9H8dw4o9QJT2rLd6ewZElhxR/nE7Ze1g6RQ+ddKiw
 nuJip1q+41HDVMbtunJlbfsGUKE9t6o3H+eLWP75YJ3A6AVA==
X-Received: by 2002:a05:6214:3f92:b0:90e:96a9:4c5d with SMTP id
 6a1803df08f44-924368034c3mr27551636d6.15.1797405745619; 
 Tue, 15 Dec 2026 23:22:25 -0800 (PST)
Received: from
 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa
 ([71.68.170.161]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9243581e516sm12852896d6.27.2026.12.15.23.22.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 23:22:25 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Subject: [PATCH iwl-next v5 0/4] e1000: phylink for the Intel CE4100 GbE
Date: Wed, 16 Dec 2026 02:22:20 -0500
Message-Id: <20261216-e1000-phylink-v5-0-61d881e9e2c7@telaak.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/2XNQW7DIBAF0KtErEs1AwZDVr1H1QXGQ01jOZFxa
 aLIdy+hG9dZfs28/+8s0RwpsePhzmbKMcXzVIJ6OTA/uOmTeOxLZgKERkTNCQGAX4bbGKcTt73
 y3lvTuWBZMZeZQrzWvncWf0Y+0XVhH3+X9N19kV8edY/fIablPN/qdMYq6ooA3K1k5MAFkg7oD
 WoHbwuNzp1ee8q1PIstl3suCgdnggGFSmr5xOWWt3suC/fWttoLaNqufeLNhiPseVO4aaxz4KA
 LSvzj67r+AnRYHVKEAQAA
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
 Conor Dooley <conor.dooley@microchip.com>, 
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>, 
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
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
with -EINVAL. v4 passed the same tests again on both boards, except the
VLAN changes, in a kernel without lockdep. v5 ran again on the RTL8211E
board with lockdep and the hung task detector, without warnings: six
suspend/resume cycles through pm_test (devices), after which the link
came back and carried 1G traffic. Wake-on-LAN can't be enabled on these
boards, as the PCI function can't wake the system, so suspend
with WoL and PCI error recovery were not tested.

---
Changes in v5:
- 2/4: READ_ONCE() for link_speed in e1000_set_itr() and
  tx_timeout_factor in e1000_clean_tx_irq() (Sashiko)
- 3/4: hold the PHY's lock around phy_init_hw() on resume, so its
  interrupt handler can't run during the reset (Sashiko)
- 3/4: FIELD_PREP() for the MDIO command fields instead of the u32
  casts (Andrew)
- Link to v4: https://patch.msgid.link/20261210-e1000-phylink-v4-0-849aa0a0bf52@telaak.dev

Changes in v4:
- 1/4: Conor's Acked-by and Aleksandr's Reviewed-by.
- 2/4: the link callbacks store link_speed, link_duplex and
  tx_timeout_factor with WRITE_ONCE(), and e1000_update_stats() reads
  the speed and duplex once with READ_ONCE(), as the watchdog now runs
  alongside phylink (Sashiko). The lockless reads in the NAPI path
  predate this series.
- 3/4: probe sets the ethtool wol_enabled flag when the EEPROM enables
  WoL and the PCI function can wake, so phylib keeps a PHY up across
  suspend (Sashiko). Only phylib reads the flag. Resume warns if the
  PHY can't be set up again (Sashiko).
  The MDIO helpers shift the PHY address and register as u32
  (Aleksandr).
- Link to v3: https://patch.msgid.link/20261207-e1000-phylink-v3-0-c9976c2047b7@telaak.dev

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
 drivers/net/ethernet/intel/e1000/e1000_hw.c        | 142 +++++++-
 drivers/net/ethernet/intel/e1000/e1000_hw.h        |   6 +
 drivers/net/ethernet/intel/e1000/e1000_main.c      | 398 +++++++++++++++++++--
 8 files changed, 664 insertions(+), 27 deletions(-)
---
base-commit: 7a58d2a78dcc87d7cf728cd4e6c11cd25db2c6ef
change-id: 20261116-e1000-phylink-9d5ccc98baf9

Best regards,
--  
Joseph Telaak <joseph@telaak.dev>

