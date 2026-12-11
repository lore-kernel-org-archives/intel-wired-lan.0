Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8C38606A681
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 01:07:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=T62H/0ph
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id AFE5E60651;
	Fri, 11 Dec 2026 01:07:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FcN0CLohCFDI; Fri, 11 Dec 2026 01:07:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C085C6064E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796951274;
	b=iBIdLOIXUz0PkJUiGip3LcHPzxV7Jd3qpqJAMKxrBrTTdIhdluDcHcub6fD6Zapo2noV
	 DG366HsJr8gSmq0A7xHl5E54XtqGWH6op3qIQumXyDdD58C58vSozaIrYX9D93cGosUnW
	 xfZ5mfF5V3y8xL79h3Ki6/V7tWHs/n76zIbfLraotn/bNyDPJGM03w+TuGoOyi+vgxuzb
	 txV0j5f4giLiS7atFghoRAyOmXuvCSDd7kXz/VlXqW35cTBrdzG0qxR+S4+qzP4GEHFNR
	 Qp7Mz9ClpmMwWUY8vVCph8ZiLcRwwNybs9q6BBzaik5ZFjUfmvwzoItrKDXhCngNNeA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796951274;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=oIEjPmUYb7cE7YvJenbXoXyTmj1PEu69M/Ff91aBfaw=;
	b=GiIOy7eNSk5X+ptA/EsVgUQgRzWlTOiZB3cstkFQEuFMOeRtcClpFU/xPj8ooOXjL1XV
	 fIvXKu0xZQTDZQ/N4fO4Pfk4x4bZhWUqXDW7kSIyWXQSxgRls/Zs41cI3qh+6qVu37tjq
	 jLZfcVF7BrXd4LJWRVQw+k/aXrtgOtyoHQUIGG0uz5R2jUODhacvUpsiywhgrUicEbNMB
	 +pg8yPs9Md+5mpjizVqYGHqG7VLB0gdRdxGfTGoe2Ifa3O/8RIgGC0SGC6if6PbilFcHd
	 TybkRv93mVRfmR2G1qYd+pIsS5XFngFRATLwcNjSX+3VPoxnfOkENRirM7JpIu6WjUw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796951274;
	bh=oIEjPmUYb7cE7YvJenbXoXyTmj1PEu69M/Ff91aBfaw=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=T62H/0phYk24yt5EXTWmzdEUsrPijRZkb+urTwpVQtisY+HEnOCK7zGpcaMFS1f7L
	 KrGTZRyj2fF+NOQpWt795QLfg5mZlL6Xtdv193WQxE55WyNOOzLs2LRr/BrdVwWSpu
	 5t7KghwV3itW95AXD/o9Ehy24sDPaCt2LGXm49+231vAarsxAxak3OEli9xp7FQDxi
	 k6NFLYY/X4+k/1Jy3f5sYZPX9aIysFDgbGokQqz6i2Pu1D3+fSqJ9s1zYIAp3ro9Oe
	 UqGqo4tIkr3b4mGSfmI7B+4pXC0lPSmlCfOd6G1czDiliypTRM4jlIAIIrNqOsHF+0
	 UG+VERTIavobw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C085C6064E;
	Fri, 11 Dec 2026 01:07:54 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id C53E0426
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 01:07:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A747E80D47
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 01:07:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id M-Wg3e_ICNWl for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 01:07:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 85EF180CF1
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=209.85.128.180
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=209.85.128.180;
 helo=mail-yw1-f180.google.com; envelope-from=jttelaak04@gmail.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=none (p=none dis=none) header.from=telaak.dev
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com
 [209.85.128.180])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 85EF180CF1
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 01:07:52 +0000 (UTC)
Received: by mail-yw1-f180.google.com with SMTP id
 00721157ae682-8b4d543b6b6so2655987b3.3
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 17:07:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796951271; x=1797556071;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=oIEjPmUYb7cE7YvJenbXoXyTmj1PEu69M/Ff91aBfaw=;
 b=AVGHKYw2pWTzucL1gT+A4fx0y+KeFJ9dfidWnlggFMgILMbX2akBs+AqdCfggeZj8i
 safDnz/Z2VJaqTM63gXTb9CqyUOkKd195Qwn52gl3/04Fz++xQfFOFXGiyEtJbnRwwGP
 y3ChrU++nsqOqS3ZBP3KamOszVRjmjR/YFr/pfanL4c9A52XauLdP0PYimxPjPP6DSCm
 eN20JTB8aDJ7Gwb2fBjZBuw1neNK25we3DN1R1Xp3zyCRsixsJjWQaMsdr8pANiFiPXo
 ZmDmbCje8O8VdQuiEQJCp8Ai8Nzr2Wer/PcDHmxo8HFbJy/zjdfN0RuhNWOTUbIrmmyB
 kkxA==
X-Gm-Message-State: APuU4Z+i0pG4f6xmx1MDcLSwrIdoOCbUmSpEgXotHetBAJXQ8DGOTK6g
 27nwPwVXZS8dbPbhan+sZkCXyPPRlpt717A39skFn9zZN+faRPt+CkmP
X-Gm-Gg: AZFdTZdBZeIKDysuCQdte89W60DuhMkrL+M9pcS0FLDvLOASMG/hpLaSxI0an3YA8NC
 8PmZ+2RDkpLOMFAnLG52gItx+DojMDgpXltma/j32fvVS5GRJe67lCq1tleeSP1HCXuVLD9cWr+
 /x/U/QK28kFSQ3FFBTWBG9eJgcRpePcE5Xv6n1Gv6XBCTJ7JRuiBS+sQrzqz2xA35FFizJAzcaT
 8cJXh94y08oXAIrXaTb/wiHawgC6QqwZtk0cu0NII6oFFWdht2KdQTPlkda497/bXxUGgagC1gN
 x5wa8XMm61yJA6X4uDZdyTMPQK8z6oiK8o9IrL8Vejuu8puwpPrLEFXFqz5vpdMRkQ/0+V6JdsT
 tlPRmdxaz4rxI2obTOm2N/Lq65rtZDRNN7iZylHZEOkP9oms8b4/zIVTIJG9w18KvZGpQDdPPo6
 L/8uLBVprZn663P4wlud5l9Qd5a4SE5IQMTgHleFFmhblp3yKwKXD1wW3sppII2GdBsoHDqY2tS
 jw85opKFPfUgV1ui8MTLHQ3lRfBV9YARkJU0/DyOtMAQAXSUtl13M9gEPMEciSIMCLI4rf9fdIj
 UgFtfqCLMbp9zBPpI16Xzc9q58KcH8HKOJ78FyDo8PExHwhEgMiff6YqNtZiKh6QS45l4eOjOBn
 jAupir2jel3klg9Zgg0INZdQxKvITGkIrCKPBCXFTZUygCLe6APuEU6oHuYI/AqhsD1iryWyHTT
 MDITApKuMcLnRTUY9oEpE+A7TC
X-Received: by 2002:a05:690c:c057:b0:8b5:6583:a09f with SMTP id
 00721157ae682-8b75eb2cbcemr3654257b3.100.1796951271213; 
 Thu, 10 Dec 2026 17:07:51 -0800 (PST)
Received: from
 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa
 ([71.68.170.161]) by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b75ea60483sm3904717b3.6.2026.12.10.17.07.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 17:07:50 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Subject: [PATCH iwl-next v4 0/4] e1000: phylink for the Intel CE4100 GbE
Date: Thu, 10 Dec 2026 20:07:46 -0500
Message-Id: <20261210-e1000-phylink-v4-0-849aa0a0bf52@telaak.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/2XNQQ6CMBAF0KuYrq2ZaaVQV97DuChlkCpBQ7FKC
 He31o3i8mfm/T8xT70jz3arifUUnHfXLobtesVsY7oTcVfFzAQIhYiKEwIAvzVj67oL11VmrdV
 FaWrNorn1VLtn6jsw92h5R8+BHT8Xfy/PZId33fu3cX649mOaDphEWhGAi5WAHLhAUjXaApWB/
 UCtMZdNRSGVB/HN5ZKLyMEUdQEZZlLJPy6/eb7kMnKrda6sgG1e5j98nucXgzi4xkUBAAA=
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
with -EINVAL. v4 passed the same tests again on both boards, except the
VLAN changes, in a kernel without lockdep. Wake-on-LAN can't be enabled
on these boards, as the PCI function can't wake the system, so suspend
with WoL and PCI error recovery were not tested.

---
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
 drivers/net/ethernet/intel/e1000/e1000_main.c      | 386 +++++++++++++++++++--
 8 files changed, 654 insertions(+), 25 deletions(-)
---
base-commit: eaa70393761c84ed0860f2a13dc54836eca039d9
change-id: 20261116-e1000-phylink-9d5ccc98baf9

Best regards,
--  
Joseph Telaak <joseph@telaak.dev>

