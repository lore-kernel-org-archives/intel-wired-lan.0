Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E96C7606A68F
	for <intel-wired-lan@archiver.kernel.org>; Thu,  3 Dec 2026 06:13:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=k9AOewr/
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C2763607F2;
	Thu,  3 Dec 2026 06:13:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rMsC5lPA7S4s; Thu,  3 Dec 2026 06:13:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BDBA460F2E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796278437;
	b=J5+R4NdjsPOLy2TSWh7BcL5jQ8oOaDmogEWNH8w/Je8H+lJKIJjg52l09Z18kjSv54Ms
	 hI6UG6hZ0t61wtdMRqwOZEOoGIYFadMiFhnKVKqOB2Fkg1O0IEtgVbFkUDjRlmCFRPiRI
	 aUnL6jogbGJA66qFZm9ulB2BuMKPT0CfwVNJQFqOy8iz4zBhYTsCgclrBxLZv3MVGzu7e
	 hVyf5df2nK+Z98VjlEDhKP43jHbMxTTKQ8rodop9RESNKPFvLcjUn+i+AME/LQ2Gkbh8V
	 XT3lmzdTZi5jjAAlUJ51kfVmNXP+AqPpSDAhJne5+bmVTuE1E/HsiRcDe4hpM9LP4xw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796278437;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=YWcuFiR88YIL3UETEsNeoK3Nnis9tesz1BB0oaOfK6c=;
	b=dRhJeI+3KUXWkBaqj3OxjD9RygP3QyJEhuIo9yHgk7e2YrMOHaCtFbx2aR6TSEnux6GR
	 mBxdE/gRwkm8B6ksFtvlaqdqETcPFCge977JZD1haHJ7vcUIAQ80HrjLlEltYvzgITxjI
	 LHtkIJaC2vaFLZh0HhD2SfVygkFKEGHs7rF1P9S9X1nQuDjRkd3bdvLF+0ODmmB1ixMfO
	 uVUVzqYahyya00278urK40lK0SSi9TieRiZJMdL7MmH5f5VmlULRmbyB+hM4Dv9aUqJxe
	 pg2NY0MhdNvychUGd29i7zLQLl3VwGxgCLx/2pJseecJMg2oS0zsqSM28SO1jlT1Xyg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=none header.from=telaak.dev;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796278437;
	bh=YWcuFiR88YIL3UETEsNeoK3Nnis9tesz1BB0oaOfK6c=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=k9AOewr/Vp/ZOzH1nVfJj27ac5a74p7WZFjMny6sjnHKmMaQd9L4bcuDEVB+y2GDf
	 eAlNB30iI9IpNVYZMmiyAWA74xCo/L38XpcJjGB4K+tKAQH1tx8og51VQ6h/igLiDq
	 6sT8dpaZKuW+ROcj+RYxWB/Ee3j0IxcrapV8oRE95o7bN3jQ2rXt0iZtEr44cM6S4Z
	 QWkp9Mq1A09rWP0FRKPPysLTAsFrdIzQUzq6Ntr3CyZHIjuHx/4sCH+yUHewprNrOF
	 hkzfkTqtF+ZpcABD2Zeklwy8gnGL+aEalsSrMSZvKiZnGVqd2z6VZAckCgbh4/N0/i
	 BTs2cRNp1dHlA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BDBA460F2E;
	Thu,  3 Dec 2026 06:13:57 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 42071158
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 06:13:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 256EF6F37B
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 06:13:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eXAaUumLrgrn for <intel-wired-lan@lists.osuosl.org>;
 Thu,  3 Dec 2026 06:13:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4D48F6F4B6
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=209.85.160.179
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=209.85.160.179;
 helo=mail-qt1-f179.google.com; envelope-from=jttelaak04@gmail.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=telaak.dev
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com
 [209.85.160.179])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4D48F6F4B6
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 06:13:53 +0000 (UTC)
Received: by mail-qt1-f179.google.com with SMTP id
 d75a77b69052e-536c8f958d7so105496281cf.1
 for <intel-wired-lan@lists.osuosl.org>; Wed, 02 Dec 2026 22:13:53 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796278433; x=1796883233;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=YWcuFiR88YIL3UETEsNeoK3Nnis9tesz1BB0oaOfK6c=;
 b=0HK8DadWyij4Embv+4xc7+SoW+k2Hre2GL9UcFQe//7lEjkASBh7kA4IQAI+YLRdNq
 hkVxSP8imAnmpQ7L2OMmqELM+9iEGo6bKFzKBmWeBJB4K2TOIaNjPb6D8qDdFhGFc7Nj
 hzc9uNQ+arnhwe4c3zd2KRwUd/MDPYnzkBN0vhqEH5E4ZklZpzUc6rUPoUK3Wx1mpbRT
 2QLgyHahy5y8Go5siEHPDlIpZYzpnusAQG71/gX+50ZpYMz2tdrilcSFRRcoCzKEsg+O
 eGp43PQjb+Da0QrwIXXLX/ZPC1M8M3pi6va6eJy4vgvoTaDAP2URM3mJBHl/7FEJC0qf
 2mwQ==
X-Gm-Message-State: APuU4Z/mg7mBeygaS1qlamqHEupfkyYODq2FZMcpWfmx3qpiZ8ASDCqI
 GAWj5/gxOl+ZeUJM/gEXnN/qPc4mgBaCAhaWzaucIY1pSNg4iGbssncl
X-Gm-Gg: AZFdTZcieXqFCKVcAkHaKwnO/4vkkyoX/Bj5n+lbI8nivJcHk/ttpOZv9NyCnNEKEJv
 sjto9ceZi4qdFD3IKQQoEla67F3SMgUCNL7Ye9v+ntI2cAumJiiol/OSY2bTTEMzadewJlW/SvR
 cjPoJBBSlEHm1U6M6aeTKUSwGca9yjkmJiN8qS5V3sneKorSu11B9Q4GqtfiLUHMQb9uUB48WBE
 /xNLlqla2Iy3GJ9/Rcc9kPEc0wTvX0BqvL+BlGUSdSwzOtB7nWayKeXIv6NbT7SAAX7P2yBl+ys
 SSJLWCWfVVnz0gNKjte7x20x1ftMWHZLEhcnGHf1s60UJd7kIJhqCLivFOEkH61x6PzEcuUiesn
 2nJYDaiVi0mh0jbLRVZxQoefdEVhNAJJlhDbxN2Ho3MgXxSERzR4fuw+h4Qb5vkkpwPLZkhkz5h
 kNR4DEb2D2M7tdIrt3zEmPzxYk5R2bnSVFsxhv0j3eowLAj7Oe4cqahHX02eXPdXtgSdaRzcomo
 BRLWuVRkrNDm/30jmbibHUlCzM343YobKIr7bOdrq3xyGQlDrU0/B5MncpDqTE1P1USeu6Voq8x
 h8ZxVDRrRqcFq9lUbqcTB3RBnMFk7TbMlVp/DHjX6SFWNEwJAnO3vmeyMQDJjA5OBFZp/X4dQT9
 mk71tdzJ6nFNQu9ZD/545/Xx+eCJV8wcPqf4O6dv2X3GeRzFAHn7J30wpYYfKpVBtBO3xtqqE1s
 8wEKt+Hxvt1jJmeKN9ifnY1d/C
X-Received: by 2002:a05:622a:428d:b0:55c:54f1:a9fa with SMTP id
 d75a77b69052e-55d769e7ea5mr806455461cf.30.1796278432658; 
 Wed, 02 Dec 2026 22:13:52 -0800 (PST)
Received: from
 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa
 ([71.68.170.161]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-949ca98d9d6sm3077137885a.18.2026.12.02.22.13.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 22:13:52 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Subject: [PATCH iwl-next v2 0/4] e1000: phylink for the Intel CE4100 GbE
Date: Thu, 03 Dec 2026 01:13:46 -0500
Message-Id: <20261203-e1000-phylink-v2-0-0a8f80515363@telaak.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/12NwQ6CMBBEf4Xs2ZpuExvx5H8YDqUsskIKaWuFE
 P5dqDePk5k3b4VAninArVjBU+LAo9uDOhVgO+OeJLjZMyipNCJqQSilFFO3DOx6UTYXa215rU1
 bws5Mnlqe898D+DMIR3OE6teEd/0iG4+7Y9txiKNfsjphJrJFSfyzJBRSKCTdor2iNvIeaTCmP
 zeUoNq27QtfIiSlxwAAAA==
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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
EEE, which the MAC cannot do. Without these properties nothing changes
at run time; E1000 now selects PHYLINK.

Tested on two CE5300 boards, on a backport to 7.3: one with an RTL8211E
(1G and 100M, MTU changes, ifdown/ifup, VLAN filter and offload changes,
pause, autoneg restart, PHY LEDs offloaded to the netdev trigger), and
one wired to a BCM53125 switch with a fixed link (1G through the switch,
STP). v2 ran again on both with lockdep and CONFIG_DEBUG_ATOMIC_SLEEP,
without warnings, including MTU changes while the PHY was read over MDIO
or renegotiated the link and, on the switch board, an mdio node next to
the fixed link. Suspend/resume and PCI error recovery were not tested;
with Wake-on-LAN enabled only by the EEPROM default, phylink does not
keep the link up across suspend.

---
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

 .../devicetree/bindings/net/intel,ce4100-gbe.yaml  |  92 ++++++
 MAINTAINERS                                        |   1 +
 drivers/net/ethernet/intel/Kconfig                 |   1 +
 drivers/net/ethernet/intel/e1000/e1000.h           |  17 +
 drivers/net/ethernet/intel/e1000/e1000_ethtool.c   |  36 +++
 drivers/net/ethernet/intel/e1000/e1000_hw.c        | 135 +++++++-
 drivers/net/ethernet/intel/e1000/e1000_hw.h        |   6 +
 drivers/net/ethernet/intel/e1000/e1000_main.c      | 352 ++++++++++++++++++++-
 8 files changed, 624 insertions(+), 16 deletions(-)
---
base-commit: 784a6d32afd726628b70dea1da74c9a7b37fbf82
change-id: 20261116-e1000-phylink-9d5ccc98baf9

Best regards,
--  
Joseph Telaak <joseph@telaak.dev>

