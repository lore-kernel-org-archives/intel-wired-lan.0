Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41D5F606A68D
	for <intel-wired-lan@archiver.kernel.org>; Fri,  4 Dec 2026 20:44:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=YyJKIhdr;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x7vYKewG
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 18DF382F13;
	Fri,  4 Dec 2026 20:44:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id K88do2RsKB3F; Fri,  4 Dec 2026 20:44:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1A1DB82D14
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796417054;
	b=qS+PGGqN3jXPoyTBI+yqd6Jf42bBHctietAFEsDPlGcCvRMSxZocHWrYIM0mK7Pr20eE
	 smDisEvz89/sGEDI+wpUoXLXyKkAnKQPVKLSai8rVAs01/6FidFGKX7FYzQ+3SAsGtm1o
	 ZJQT5IMe/QMrnXOOvv9wuT7T+gRq17HvsNtTcJDIclk/3t2o5BOanpk+fAsEKuZ4qme9i
	 p8QoSotVFnnTiBMEkXwe6lUoImj/GxU76A3dDQ4nT4U/geGeUfIzJC2kml9jRAoUMvQ+l
	 JtnHX9AgV7/NOFVG7vgwSMlF5f+k7lLO8ZU9Kbv/0fahSfIUot+rW2R9ELRMU3UmyfA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796417054;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Eic7SGmr77uWNzINDCyhcriWZF+7RaE41R6NaL8QlK0=;
	b=LtsPC3JkqwL6uKYF5w7V1EXTT6enuISHKAq3fAKDs2hbQZdrGRoQwFbg7fxDSeal4TqM
	 0M74vw/CoXZewHT1OEL6DjesZY67lQngL5z9c0THuDg/C4+amnxkOvVjPydGL5ksf5hl4
	 jkyxjYDFTuq45el46HrpmJOcYiHWC/9Ea+04ilTcOtq4BHUCJVATC8bMRyD31O/SIiFys
	 oEHlu5bk0Cy35m7F2qIMoZfKN4RDvhzS7nSm9wjL9jOnY3Wq06PBAlLsXpGlwuml0qU8c
	 TUn6qz1VpPv91ICww/5TDlTbq5giFE5CXPP6ikd5ju3C2cy9FMKcIAVR1dBT3g46KMg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x7vYKewG;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796417054;
	bh=Eic7SGmr77uWNzINDCyhcriWZF+7RaE41R6NaL8QlK0=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=YyJKIhdrb73qpfGFlCEkkQhb7Xd6fbdZIUXSg6NRt3y6PdZQe9miBjI2I28DwUrhV
	 YZLNRDc4iLG6F2jU4pUMS222HhK6Wb0epqZXaEJvR8qpb4bHp6ylm8YKnVLNumt11r
	 rimYhcLPASvH55Vk8At9wOFcVDUr7IUbtfJAdSxJLd0n2faOzI+j62/78SAWA8Nlzx
	 o2z8w7wKszhtAYv1HzVJbzde9Wyt06s2BKifE1ot3aKsUqfzMaD9vIwc2/vmdxX1Jb
	 h6PnWu3wnncpUqQf5/O3q632WvlayRiEEZAYI4nldxWqjGz70BkZxV+6yRNZTCZEiM
	 nyB8lJbIXT5JQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1A1DB82D14;
	Fri,  4 Dec 2026 20:44:14 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1E5B69BA
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 20:44:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1040082ED1
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 20:44:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JsXpEZ-gjpuE for <intel-wired-lan@lists.osuosl.org>;
 Fri,  4 Dec 2026 20:44:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 97D0382C3C
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::434"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::434; helo=mail-wr1-x434.google.com;
 envelope-from=technoboy85@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=x7vYKewG
Received: from mail-wr1-x434.google.com (mail-wr1-x434.google.com
 [IPv6:2a00:1450:4864:20::434])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 97D0382C3C
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 20:44:10 +0000 (UTC)
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-4a7b8abe209so943714f8f.0
 for <intel-wired-lan@lists.osuosl.org>; Fri, 04 Dec 2026 12:44:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796417049; x=1797021849; darn=lists.osuosl.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Eic7SGmr77uWNzINDCyhcriWZF+7RaE41R6NaL8QlK0=;
 b=x7vYKewG/W4cigeEBSmLFrx30VblUu7Rxp5koXoFzrZ8RW9txWRVrsDpB1+NNat+jr
 /zJT+WA6tOj6sDtzI1G9nl54s4vzgTSHNpLSykY1kO0dBrFyq6/SBJfyG24+0Mro4bo6
 zT9qM9b1I7aN9zfIjgGi5J3HGvwLSYRgsiHeH1MHwWxTSyKprRCZs/etsHQ/C4lvrc/e
 28RHUkiFx1n1M/4EomcUFWEM0BQdoSvGZ5O9gHRnZhcJ5TkPVtl23mzb8+JZ3hyJs7dc
 /6S9vEznrfU2LK1vuC1qQNQXx0VMhE5SrdeGWGspKsz5c7Tjit1i4nrRTL1s9CAACkNX
 PnfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796417049; x=1797021849;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Eic7SGmr77uWNzINDCyhcriWZF+7RaE41R6NaL8QlK0=;
 b=NKZhRVyagFPU0rMoMSMBLM3rgBW7PPWWGKabbRNd9NV1ebBhz856DhdtpzwpiqiY2D
 73F9EnZW0IlzQhxUDfBZqNKFIKMkVXzoEzo+dxyvIX6GGJBCPh6DFDx4N0MoPVVGrEU4
 vlNZch2SCsCm3jNe0FKES+6glTFWysyVjjKbvLFG+ZXZHbmxFdu3azEVxZ1AJzeAy5zM
 Cn2pO8lA9Uw48GfhTtRkKv+UrgDyUFDT/UdfOLJ5ktffIIVCwe1f2P/uMgUZm+cccJ4Q
 3aagXLe+/5dWmCVZRYBmyCAheafNj3WOI3EHFQ4IK2kPaMMiBC0tFhTELInes8yp1dPp
 MJcg==
X-Forwarded-Encrypted: i=1;
 AL+hErEPS8VjrJ+wszM2/C2eiUjRo8BA7jGH8bs5TX+rtwY/VFeocsbUAq0QiFZf3okdus7992arCXveWJNkgmZNBT4=@lists.osuosl.org
X-Gm-Message-State: AB4q+uHb+GEIJtyMJh1nzjTKikJSChXX9QFeg4JCyu4tA6sUU+uUMNXg
 2qMEcOvBJje5x6Uq3v4U3v/n3+pPwWHmeIWFIlm1rwcAdrrEABuVt8nI
X-Gm-Gg: AZFdTZdkuUM3Jco65rRtCzlCpI1muhCl/raAGOQxL7oXh3GcK072hZ8nAqg9h7ME52V
 lMGXWDv/8uit8AEjQglCnAg7tyiBSAhwx+kTvlZTgBj34KM30OB7NGE9JuwGBzw2AvPeTNpRdjY
 GirXMKHNMahE/g/BxQpfgpBPU/EgvluzG0LWY7o9QjPp/+f8QnH4wN2DKA3lT6CIpS5JPr9Ehmj
 JDEV1w36vOZdNS7PRHjLhGMpYamwh/9bkHiox8Rxssyho5m477mB6SCZFowSNl6/9T5Z5w3SraS
 u1Nj5QaHS15D0NP3sJPF6qED0LNVqV7jK2mnf7nPaooAWhJ5PdtgsCs4U6SKQpRz2hadRrQYAm4
 8zUQ3sdpq90M85cFHtwpIP2se6+eUo94op0oub6MnOkXx8N7BRvqswjTMaBypYuqKHXbAJnJLF0
 QjvLx8otmR/Fjpi6OOHXWlwRvG5HuGn6+3ml4RhfQGRBIwnq6fygzibfswFv5dj3iXdf/b/ih1w
 AzGusyIdCtA3Kc0NYiVlaY1pa1zhHfKr4jr09MnpQfEEY71+7mewU/RvZ/SZeyhjhOkGAIYR+74
 q9k4thvQ64n7K0M3F30u41sbq7kDU5kI7POTpjzGgqhQ
X-Received: by 2002:a05:6000:2f87:b0:490:71a7:6f51 with SMTP id
 ffacd0b85a97d-4d1ea5a8a51mr5947676f8f.45.1796417048946; 
 Fri, 04 Dec 2026 12:44:08 -0800 (PST)
Received: from turbo.teknoraver.net ([195.182.211.216])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d173ab8d7csm7851524f8f.41.2026.12.04.12.44.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 12:44:08 -0800 (PST)
From: Matteo Croce <technoboy85@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Mohsin Bashir <mohsin.bashr@gmail.com>,
 "Nemo D'ACREMONT" <nemo.dacremont@dacremont.xyz>
Cc: netdev@vger.kernel.org, bpf@vger.kernel.org,
 intel-wired-lan@lists.osuosl.org, linux-kernel@vger.kernel.org
Subject: [PATCH net-next v5 0/6] e1000e: add XDP support
Date: Fri,  4 Dec 2026 21:43:54 +0100
Message-ID: <20261204204400.87468-1-technoboy85@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds XDP support to the e1000e driver, with multi-buffer
frames, XDP_TX, XDP_REDIRECT and .ndo_xdp_xmit.

As suggested in the v4 review, the Rx path is reworked first: the three
Rx routines, and the clean_rx and alloc_rx_buf function pointers, are
replaced by a single routine using the libeth helpers, and XDP is built
on top of it:

- patch 1 processes Tx completions from NAPI also in MSI-X mode (82574),
  as page_pool buffers can't be returned from hard interrupt context;
- patch 2 disables NAPI in e1000e_down(), as a page_pool tied to a NAPI
  instance can only be destroyed while the NAPI is disabled;
- patch 3 removes the packet split Rx routine;
- patch 4 replaces the two remaining Rx routines with a single one:
  buffers are allocated from a libeth page_pool and assembled into an
  xdp_buff, which can span multiple descriptors, then converted into an
  skb;
- patch 5 adds XDP support, including XDP_TX and XDP_REDIRECT, for both
  single and multi-buffer frames;
- patch 6 adds .ndo_xdp_xmit, so that the device can be a redirect
  target, with or without a program attached.

The hardware only supports power of two Rx buffer sizes, so it is always
programmed for 2 KB buffers, and frames bigger than that span multiple
descriptors. With the standard MTU, long packet reception is disabled
and frames never exceed a VLAN tagged frame, so the buffers are
allocated just big enough for it, two per 4 KB page.

The device has a single Tx queue, shared with the regular transmit path,
so XDP_TX and .ndo_xdp_xmit place the frames on it with the Tx queue lock
held. The libeth_xdp Tx helpers assume dedicated XDP queues, e.g. a frame
can be split across bulk flushes, so like ice the Tx side is handled by
the driver.

Attaching or removing a program resets the device, as the Rx buffers
are reallocated with the XDP headroom. Programs without frags support
are rejected when the MTU allows jumbo frames, and the MTU can't be
raised above 1500 while one is attached.

User visible changes: the copybreak module parameter and the
rx_header_split ethtool statistic are removed, as the copy and the
header split Rx paths they refer to are gone.

Tested in QEMU, with three emulated 82574L devices connected to the same
hub, one of them moved into a network namespace as the remote end:
- drivers/net/xdp.py selftest: 21 of 27 tests pass, the other 6 are the
  qstats ones, as e1000e doesn't report queue stats; same result with
  MSI-X and with legacy interrupts;
- UDP frames reflected with XDP_TX, with a redirect to the same device
  and with a redirect to another e1000e without a program attached:
  250 single buffer frames of 18 to 1472 bytes and 450 multi-buffer
  frames of up to 8972 bytes in each mode, none lost or corrupted;
- 60 seconds of bidirectional TCP traffic (8.95 GB) while about 180k
  frames were reflected onto the same Tx rings with XDP_TX and redirect,
  with 17 reconfigurations in the meantime (ring sizes, MTU, program,
  link down and up): no corrupted frame, and the device works normally
  afterwards;
- no page_pool left with in-flight pages after the interfaces go down;
- the same on a kernel with KASAN, lockdep, DMA API debugging, kmemleak
  and a strict IOMMU, without any warning or leak report.
The other driver selftests give the same results with and without this
series. ping.py's native XDP tests fail, as they ping right after
attaching the program, while the link is still down after the device
reset; without this series one of them is skipped, the other fails.

Tested on an Intel 82574L (PCIe x1), connected at 1 Gbps through a
switch to a Realtek RTL8111, which generates the traffic with pktgen.
The RTL8111 can't send more than about 0.53 Mpps of 64 byte frames,
below the 82574L line rate, and the 82574L handles all of them in every
mode, so this is the load of the CPU handling its interrupts at that
rate, with generic XDP before the series and native XDP after it:

                     before    after
  no program           53%      51%
  XDP_DROP             19%     4.5%
  XDP_PASS             58%      54%
  XDP_TX               28%     8.5%
  XDP_REDIRECT         28%      11%

XDP_REDIRECT sends the frames back on the same device, as there is no
other e1000e. TCP throughput is 941 Mbit/s in both directions, with and
without the series, and with and without a program attached. The
XDP_TX and redirect tests done in QEMU pass also on hardware, with
MSI-X, MSI and legacy interrupts, and with the link at 100 Mbps. The
device keeps working after 12 reconfigurations under 0.15 Mpps of
XDP_TX and redirect traffic, without leaving page_pool pages in flight.

v4: https://lore.kernel.org/all/20260323182823.5813-1-teknoraver@meta.com/

v5:
- rework the Rx path to use libeth with a single Rx routine, and add
  multi-buffer support (Maciej)
- take the Tx queue lock for XDP_TX, as the ring is shared with the
  regular transmit path (Aleksandr)
- don't put the program reference on ndo_bpf failure, it's done by the
  core (Aleksandr), the interface is now reset with down/up which can't
  fail
- .ndo_xdp_xmit still stops at the first frame which doesn't fit: the
  caller frees the remaining ones and reports them as dropped with the
  xdp_devmap_xmit tracepoint, so they are not lost silently (Aleksandr)
- clean the Tx ring from NAPI also in MSI-X mode, freeing XDP buffers
  from the hard interrupt handler was not allowed
- fix the cover letter, this series is not about AF_XDP (Maciej)
v4: bugfixes
v3: removed a leftover file.
v2: added a missing 'select PAGE_POOL' which triggered a build failure
with some configurations.

Matteo Croce (6):
  e1000e: clean the Tx ring from NAPI in MSI-X mode
  e1000e: disable NAPI when bringing the interface down
  e1000e: remove packet split Rx
  e1000e: use libeth for Rx buffer management
  e1000e: add XDP support
  e1000e: add .ndo_xdp_xmit support

 .../device_drivers/ethernet/intel/e1000e.rst  |   15 -
 drivers/net/ethernet/intel/Kconfig            |    1 +
 drivers/net/ethernet/intel/e1000e/e1000.h     |   66 +-
 drivers/net/ethernet/intel/e1000e/ethtool.c   |    1 -
 drivers/net/ethernet/intel/e1000e/netdev.c    | 1853 +++++++----------
 drivers/net/ethernet/intel/e1000e/param.c     |    6 -
 6 files changed, 792 insertions(+), 1150 deletions(-)


base-commit: d5cf954cebe4f175dfd834e1dc471a3aa203ec7d
-- 
2.56.1

