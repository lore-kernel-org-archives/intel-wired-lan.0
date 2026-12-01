Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0B46606A33E
	for <intel-wired-lan@archiver.kernel.org>; Tue,  1 Dec 2026 07:21:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=yyv8pfYU
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8817240704;
	Tue,  1 Dec 2026 07:21:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zERzWsyQLDIL; Tue,  1 Dec 2026 07:21:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4CB88406C2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796109686;
	b=gePHbBttBOO2BT5lk4GnJgZJE7WO4VOvzHJl9Ho0CakpELlqa4heF+c4P1INfguqzFRm
	 q9mNOSYFWu0qFUyxrvbL5najENS9RugE7wy1prp5DdHOq8xtPIGZm+Te59XAnFOeLfkXf
	 a1nm/CAXAzFGzO2k5LhciL5E28HPqKXog6qKKomIg1U0FpgbkXI+U8CLmQfnyVrdudqY4
	 7pvVWahVhPFJlLvkWQAW3nxEbtSXZmOIO3/wvsnL9juelcbn3MlIDJfX74/lyJis+ZO1M
	 VXtKPMQ4LTqgIbsdV/QJ0ZH+zSswpvxPGQZd4deGrp3+04xRC4qmTWgvqDlVoW3mbng==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796109686;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=IzitqabT4xo8fn0p+sgK+x6+BYhgdHNUAWdDJ8HLQxs=;
	b=LamwYVWjrt9VBsNAh3YwC8TreuYRCMsHtKUvb+lrqjZRhZ1ISvuy8RTxA58zr8FmRs7c
	 2KzVSHRpaEJoQOor33+QJG3E1+OfVeREyfy0fGbzfHg+jZ3DHMYX87y6SwsbwwrwQfYEU
	 aZ79Gwzv5xLJXU85XzJ2NKJqpuiEU2RyKL/0xN0tOe2DbZGNIGgQZaKFnu8Wv+BBogJVb
	 R30u/kyqdBzuTxE8sngI+QfL05UHvTdpC2whR5qwAsUkVd/6tLKfO6wCptM9XqwLPCVBW
	 0ifb70Gwr4HMjrJwljDSW4dbBvoOoQ87QNq6VHK2AinBbI/LBmmQ7/gUpcc9aFEcv4A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796109686;
	bh=IzitqabT4xo8fn0p+sgK+x6+BYhgdHNUAWdDJ8HLQxs=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=yyv8pfYUbNsgL+V+PrVXi0WqHlcNOre28W/w9T1PMUQ/MaulKWjG5BauIfnlJcRcP
	 duSw8Nmfe2RCXjfj2hfi59112fCfLrbVYkjnAyWNHBiyJPqLbDjlJ6yCUtdy6aADLu
	 YvXnONPJb7BUr41KyQq1vHJBL8RD31i7iT/lrjO167agENYS/5AqijZBy4roTz6Mb2
	 NJG0doxueK5fSG8ZVOmNAroX1Mvh3k9qt2kKWYBu3fQaxDNRGlujQnNiy0rJbn4mfN
	 UH5qqPDj/aEZwNNpP8zg3vxvIIFzCp8r9v75jvX3O1RFXZq7WnpOGRlFWu0DT5lgR2
	 97AJpYG1+T/dA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4CB88406C2;
	Tue,  1 Dec 2026 07:21:26 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9947649E
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 07:21:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8BA5240024
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 07:21:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id C3p1hnV9PEM5 for <intel-wired-lan@lists.osuosl.org>;
 Tue,  1 Dec 2026 07:21:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A443440087
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=209.85.128.170
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=209.85.128.170;
 helo=mail-yw1-f170.google.com; envelope-from=jttelaak04@gmail.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=none (p=none dis=none) header.from=telaak.dev
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com
 [209.85.128.170])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A443440087
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 07:21:23 +0000 (UTC)
Received: by mail-yw1-f170.google.com with SMTP id
 00721157ae682-8b4d86f5328so76186827b3.0
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 23:21:23 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796109682; x=1796714482;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=IzitqabT4xo8fn0p+sgK+x6+BYhgdHNUAWdDJ8HLQxs=;
 b=bGcgs+iXMK5PY1FVLM4XHPheLs2clCpUP1Sg6s0rym/EzWmhxkPBI34y7YziawcJNt
 10H6wnhysTJ4Zj3uTzk1JzIbsWKiv7QO2KI/1H7EgWo1/sIXNA8H5uXXaiW57IQrChYE
 gwhMxgVyj1gaYBdnAw6ri2XX53uH90JWraEPIxYCNGcNFfzAELFbisGtFKci7WkKnvuz
 MKXM8qmovCk/vTivP/1ujnige53/JjhS/h70JtmSk/tfGNX6tcJuAX/rn1gKWd1Zimky
 8RQCinyXYVEHVHoiVVe1o9vuZJv9HPz4KUorvrAY+Se29k6GUCWiT4vs/BAYB0Gad9+a
 UJiA==
X-Gm-Message-State: APuU4Z/OXArfcijXhqxzoEjoauYlCAQ2KcQxYozEiDkS+8N+SKj1biGw
 Dbusqmwr5rXOYxIkqy93ZuoU0gg9DxjNw8L+YBt1b1rwt4MZL8+94npq
X-Gm-Gg: AZFdTZew5QETZViMseJahAFWp4RQpBjFgrJGaNV00H6YjbabE9Ts/Kmgw20RKMaH4cu
 zpFh0ydq8DcxnnYPXy6X+hLy/6cJfyXz2eeJ0Ht+bybj3u/r6QIMLkPkSygJCZFB3XCppLI+ROY
 LAvuexjMz+3UxAoMkc5niDpyR4+DtQ+pwFoNncdDgrfum4r6sUy6t35V3+IkGx1nOYFdEWL/Vxe
 NdsDHjmI0EVaF4nfQU8p2VkFM8K33hS9TxCmArCYf46kEq6gG7Uq51FGUihmzjlb5yXy9hQk/4q
 mt6XQohRI5H6dXdEHgGLtawyLh8V4Gu+xcrWZgnQfzzFvk/f491SyFEFOj+56O66q6KP3/DNKtx
 KkCzcrl1MbbNLODYbpMipGLjyqW2wJDcKEhiEByw7RIJIjssGNBneb9Q6g2KRtmBaHM5SR/LqDn
 iFjNQL3G1oVciXlUFtD9e9xZ/ktsCe8FbN5e9TxJv6IV54DuG9jD3cOTaWurX2NLYEKrv1OJ9Bm
 Sveel7C9e0uX8jZL7oNqfvZ6ToWSSsiBz+kx2c4X7w7y7G22kfTHpeBHlzLzMV9n2xouKYmWofR
 5pphkizJKHwO3TeSXOWiHW/AOelirut58Y514lZQTvl1K/onRNfCGe8Qq75xUs/+OSa+W0vWsps
 4o7NKBSdAA00m+w80TnvoQEmc2ydgORk8YihDPGzz1LIvWRvIti3eezVqyXY1WIfCJrMHUgKxn7
 N+qRHiJtxQiC16rMYZ9z1Sxxk=
X-Received: by 2002:a05:690c:6d87:b0:88f:ccf7:25d9 with SMTP id
 00721157ae682-8b520504b49mr194480457b3.60.1796109682090; 
 Mon, 30 Nov 2026 23:21:22 -0800 (PST)
Received: from
 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa
 ([71.68.170.161]) by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b52028c7f5sm141501177b3.12.2026.11.30.23.21.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 23:21:20 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Subject: [PATCH iwl-next 0/4] e1000: phylink for the Intel CE4100 GbE
Date: Tue, 01 Dec 2026 02:21:16 -0500
Message-Id: <20261201-e1000-phylink-v1-0-21e6f1c816a0@telaak.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yWMwQ6CMBAFf4W8s5t0SSTWXzEeYFlglVTSomII/
 27F42QysyJpNE04FyuivizZI2TgQwEZ6tArWZsZpSsrZq5I2TlH0/AZLdzJt0cR8aem7jxyM0X
 tbNl/F9h7pKDLjOvfpGdzU5l/O2zbF7/KnS97AAAA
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The GbE of the Intel CE4100 family (PCI 8086:2e6e) has an RGMII interface
and its own MDIO controller. e1000 only handles a PHY it drives itself,
so a MAC wired straight to a switch port fails to probe, and a PHY on the
bus never gets its own driver.

This series lets the device tree describe the link. Patch 1 documents
the node, patch 2 hands a fixed link to phylink, patch 3 attaches a PHY
on the MAC's MDIO bus through phylink, and patch 4 disables EEE, which
the MAC cannot do. Without these properties nothing changes at run time;
E1000 now selects PHYLINK.

Tested on two CE5300 boards, on a backport to 7.3: one with an RTL8211E
(1G and 100M, MTU changes, ifdown/ifup, VLAN filter and offload changes,
pause, autoneg restart, PHY LEDs offloaded to the netdev trigger), and
one wired to a BCM53125 switch with a fixed link (1G through the switch,
STP). Both also ran with lockdep and CONFIG_DEBUG_ATOMIC_SLEEP, without
warnings. Suspend/resume and PCI error recovery were not tested; with
Wake-on-LAN enabled only by the EEPROM default, phylink does not keep
the link up across suspend.

---
Joseph Telaak (4):
      dt-bindings: net: add the Intel CE4100 GbE
      e1000: use phylink for a CE4100 fixed link
      e1000: attach a CE4100 PHY through phylink
      e1000: disable EEE on a CE4100 PHY under phylink

 .../devicetree/bindings/net/intel,ce4100-gbe.yaml  |  90 ++++++
 MAINTAINERS                                        |   1 +
 drivers/net/ethernet/intel/Kconfig                 |   1 +
 drivers/net/ethernet/intel/e1000/e1000.h           |   8 +
 drivers/net/ethernet/intel/e1000/e1000_ethtool.c   |  36 +++
 drivers/net/ethernet/intel/e1000/e1000_hw.c        | 135 ++++++++-
 drivers/net/ethernet/intel/e1000/e1000_hw.h        |   7 +
 drivers/net/ethernet/intel/e1000/e1000_main.c      | 325 ++++++++++++++++++++-
 8 files changed, 591 insertions(+), 12 deletions(-)
---
base-commit: eacacbbea61ffb13e053f9dca732f007b924ef8a
change-id: 20261116-e1000-phylink-9d5ccc98baf9

Best regards,
--  
Joseph Telaak <joseph@telaak.dev>

