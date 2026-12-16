Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D59CB606A68C
	for <intel-wired-lan@archiver.kernel.org>; Wed, 16 Dec 2026 10:23:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=ezFqt4ZN;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lnboyVRX
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B9C7B82056;
	Wed, 16 Dec 2026 10:23:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gjjHjKq8eKIE; Wed, 16 Dec 2026 10:23:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 90CD382094
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797416623;
	b=oOl/k3feOEGLsNjgFxWBsGtYYijDJ3xgaLlqnR52BQDiVjgeq9t8qr44XwI7kYE5w9ca
	 IsJq8SVQZtS2tP2WQu0zj6zlEj/tUu+iSZrlmjOrIFF/H9fMBmhQyg+ichyTm1fnY65c/
	 on/1eOr9m7+ODsG4eW9kAt1X4lNAx5R9GxAKVtPJylzBQW8BAvvgMEanLpuShLhb0srr9
	 ZkVLDeHzyHNtvxTjxUnuXvC51YnQUfDTS8lqoBkZt5kmRYhTcecRWIAfEho8YsY+dRTda
	 kZqGVoDG0Ex0RKWw0SE7yB/FWT3oinnrKWfBipntl/ZPgFo2/1HRcxlv1YYtaB85tJQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797416623;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=mQweqIPq5xQNVuWbgGrP806nitFQRUWRtsSZsxaGcQg=;
	b=ZcZidzRF/k87cFrb1JD1xjLUsVv6rseNRTIoTUBRqh3RmmaJPk4OsXlTaTp+WDa5Yayy
	 bpPY8FfWfdJLtwLberM+TRg2gk9iGWm/Lk3rZOzGrgj0ofSWY9+jEmjEp/MEIT5aTqw46
	 Jn661tMWJq4zKUYDKnzduV0oqffyWcoerb+LtMzNXPtMPZ9w19dK2lZ1FV4VwsTzvhpO+
	 DQ/YnsDkGDnAHCoMc+P6okXkL2ZvPN4hvZEVL/UWRBORq6xiOv49kPTiPV7LzJ2IYTvXj
	 CU10MQ2E4oX+hnMFtQa0lrvoIjMOGkNac94aKVeFgxqOApdytL6H2KR1gNAY8SgGi/w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797416623;
	bh=mQweqIPq5xQNVuWbgGrP806nitFQRUWRtsSZsxaGcQg=;
	h=Date:Subject:From:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=ezFqt4ZNUC3zob+08Dq75FiofW+wqH0aiITPa5FKK0+6ObgECcaWtsC21qWkMP/uX
	 NzkTy9EKbcHDT+2ydl2l6F8ldPYRyfq191EovG66UMUEEk15d6Rt07pbUr5+j2bY7Y
	 BaKrs9nopVLH1k68maUr2pPaZ1E/3jzSFSfKzdc2x7qG7YiVAW7/GtETcYYu0qeJGY
	 Lbq0gmLohrDmSLpd4iYi0dixTgTGqhwEMTyNBSvEBZDwHlb+rD1hANYIVYlVtlzmsh
	 ahfYp57aN9ZnyfHLzdg2XIjeEddCuweb+oQ4nDDYhdSwNHiNTeuyxTJJUCx0Wp9yFz
	 TnMe7v/FwIKOg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 90CD382094;
	Wed, 16 Dec 2026 10:23:43 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 252B9111
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 10:23:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 2220540AB2
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 10:23:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nLB6mnqF1Maq for <intel-wired-lan@lists.osuosl.org>;
 Wed, 16 Dec 2026 10:23:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org DBD7E400F1
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::745"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::745; helo=mail-qk1-x745.google.com;
 envelope-from=3qmyiawukd2ers9mhfnnfkd.bnlhmsdk-vhqdc-k9mkhrsr.nrtnrk.nqf@flex--stani.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=google.com header.i=@google.com
 header.a=rsa-sha256 header.s=20260707 header.b=lnboyVRX
Received: from mail-qk1-x745.google.com (mail-qk1-x745.google.com
 [IPv6:2607:f8b0:4864:20::745])
 by smtp2.osuosl.org (Postfix) with ESMTPS id DBD7E400F1
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 10:23:40 +0000 (UTC)
Received: by mail-qk1-x745.google.com with SMTP id
 af79cd13be357-949b0d322fbso270296685a.3
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 02:23:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797416619; x=1798021419; darn=lists.osuosl.org;
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=mQweqIPq5xQNVuWbgGrP806nitFQRUWRtsSZsxaGcQg=;
 b=lnboyVRX8E9HLVeLXHsIH05fVLKS1hPN3Y6ALmPGvXxV1ArjXaMPPSpWvif82uAvMN
 74bfIK5h/KoAYxNN3EXfo7Oiw9+zNr+14ySXmupcBmoBfUeyl18bsoQPLOmm4oxp3ZCX
 XZMC0N3Sjo+gBr2HyEfQqvl6K06jR1VFn4ud6UZaT5yl+qbHHoam6G0zejceaW+I6GWs
 GIqA1pGSq/yg+MBcLXMnBhaGAn5G8B6pYOqv3DK6fGv2LqPxTfkPm9vqC/RppsCrrmAH
 L1g106qYsAtoEXFW/gz5/lgYwgdLOCVcWqbr5lkLuD0/iV75CveL8+KQo6o7xJcY7gXY
 8QQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797416619; x=1798021419;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=mQweqIPq5xQNVuWbgGrP806nitFQRUWRtsSZsxaGcQg=;
 b=SyVRqD8dNdEZBjjeSGYu8mQq2E2h99OVz6fCp2VScPXhfA41cO72uTfdVNt624PhOl
 WK0Y813nQFMh6bUlkRLRkIEPdi181t762TxjBrb32aQWvXA7ZmHs5oXyYMpoTaN2HLhP
 6aCbaHIPWqSC7bconBgWkpD5HHwqn0XxJXY4+ps+TMV4wogvzOiijq2THxcxL178xPaH
 GkOU3B0uGSmml7wyR0k7jBcw4Itf0lhjhPskv/UYU9jh2RGfgRso6rc7i4wlfrwlH2Zi
 BEfJoNTx/tTY+ocCA8Ec1Fvg4zCKAkfOO5e8os/5CrmF/DWbNSKHbVETovRalXQ9iiDL
 A7OA==
X-Forwarded-Encrypted: i=1;
 AL+hErF2keS90H83R9yPVFZRCh1A5YJB5EvlbhI+NaGCoPEbUB6CYlW4D/HBx/ES5tnvLAfWHaXDJRzjusU1Ki+sFLo=@lists.osuosl.org
X-Gm-Message-State: AB4q+uHLsrNY68ucr4T/01K4uade9E0y5hwMgQarfVwLfgyj6kcnRgHw
 yda4EC6Hm/DEDfQpUAsR5D3gOjzZbnA/e33gulOnjPveCC3DyzjeSdrHElhyVgTNYN+M0tNF9dM
 hvg==
X-Received: from qkbcx13.prod.google.com
 ([2002:a05:620a:51cd:b0:94a:ce95:3f95])
 (user=stani job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:4448:b0:94b:3ed7:2002
 with SMTP id af79cd13be357-94d80b055damr263335385a.59.1797416618810; Wed, 16
 Dec 2026 02:23:38 -0800 (PST)
Date: Wed, 16 Dec 2026 10:23:17 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216102331.1525250-1-stani@google.com>
Subject: [PATCH iwl-next v2 00/14] idpf: add PSP offload support, part 1
From: Stan Iliev <stani@google.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, intel-wired-lan@lists.osuosl.org
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 David Decotigny <decot@google.com>, Madhu Chittim <madhu.chittim@intel.com>, 
 Emil Tantilov <emil.s.tantilov@intel.com>,
 Sridhar Samudrala <sridhar.samudrala@intel.com>, 
 Brian Vazquez <brianvv@google.com>, Li Li <boolli@google.com>, 
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Daniel Zahka <daniel.zahka@gmail.com>, 
 Willem de Bruijn <willemdebruijn.kernel@gmail.com>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-26.6 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds PSP (PSP Security Protocol) [1] inline crypto offload
to idpf, through the PSP device API of the PSP core [2]. It comes in two
parts. This is part 1, which adds the control path.

The device encrypts and decrypts the PSP packets. Its control plane
(CP) holds the master keys and the security association database
(SADB) of the TX keys. idpf manages them with new virtchnl2 commands
over the mailbox:
- the CP derives an RX key from a master key and the SPI it allocates,
  one synchronous request per rx_spi_alloc;
- the TX keys are inserted into the SADB asynchronously, in batches of
  up to 101 keys. The SA index that the CP returns for a key goes into
  a TX context descriptor of each of its packets (part 2);
- the SA indexes of the released associations are deleted in batches.

Part 1:
- patches 1-2 wipe the mailbox send buffers on release, as some of the
  messages carry keys;
- patch 3 makes the mailbox workqueue visible in sysfs, like the PSP
  workqueue added later;
- patches 4-6 add the PSP initialization and negotiate the crypto
  offload capabilities and the PSP capabilities;
- patches 7-9 implement the rx_spi_alloc, key_rotate and get_stats
  PSP device ops;
- patches 10-14 add the TX key state, and the insertion of the TX keys
  into the SADB and their deletion.

Part 2 makes idpf_tso() run after the splitq TX resource check,
implements the tx_key_add and tx_key_del PSP device ops and the TX and
RX datapath, makes the idpf netdevs "ops locked" and registers the PSP
device. Until then, the only change visible on a device with the crypto
offload is the capability negotiation.

Both parts, 25 patches on dev-queue, are also in this branch, for those
who want to test the whole series:
  https://github.com/staniliev/linux.git idpf-psp-v2

PSP is only enabled if the CP grants the new VIRTCHNL2_CAP_CRYPTO
capability, idpf works as before otherwise. The crypto offload API of
the CP uses the virtchnl2 opcodes 560 to 566, the
VIRTCHNL2_EVENT_PSP_ROTATE_KEY event and the VIRTCHNL2_PROTO_HDR_PSP
protocol ID.

Limitations:
- PSP version 0 (AES-GCM-128) and the splitq queue model only;
- the RX datapath only recognizes the IPv6 PSP packet type, the only one
  the device reports today;
- the PSP statistics are those of the whole device: it has no per
  function PSP counters, so they also count the PSP traffic of its other
  functions (patch 9);
- the CP also rotates the master keys on its own. The PSP device
  generation follows the master key generation of the CP, so the
  associations of a discarded master key stop matching, but such a
  rotation isn't reported to the PSP core (no notification), as in
  mlx5, and the RX key allocation which first sees it fails with
  -EAGAIN, once (patch 8);
- the PSP state doesn't survive a hard reset: the PSP device is
  unregistered during the reset and registered again once the reset is
  done, as in mlx5.

Changes since v1 [3]:
- rebased on the current dev-queue (v7.4-rc6), which has the deferred TX
  key deletion of the PSP core, see part 2;
- "idpf: psp: add support for fips compliance status" is dropped from
  this series: it will come in a series after the PSP support, with a
  netlink attribute instead of the log message (Daniel);
- patch 4: say why set_config() only returns 0 (Daniel); idpf_psp_free()
  comes with the PSP work in patch 12 and doesn't unregister the PSP
  device (sashiko); idpf_psp_register() checks max_vports;
- patch 5: Reviewed-by of Aleksandr;
- patch 7: no check of the key ID of the SPI (Daniel); say why the vport
  ID is copied (sashiko); don't wipe a reply without a buffer;
- patch 8: the per key phase tracking moves to the RX datapath patch of
  part 2, next to its reader (Daniel). The PSP device generation isn't
  pinned to 0: it follows the master key generation that the CP reports,
  see the patch and my reply to the review of v1. A rotation request
  that times out fails, and its late reply is logged (Madhu);
- patch 9: virtchnl2 names requested by Intel:
  VIRTCHNL2_OP_GET_PSP_STATS, struct virtchnl2_psp_stats_request,
  struct virtchnl2_psp_common_stats, struct virtchnl2_psp_addon_stats,
  master_key_generation_id and active_master_key_generation_id; the OEM
  ranges of the PSP capabilities and key domains are gone;
- patch 9: the cached statistics are cleared when PSP is initialized
  again, and the add-on statistics don't depend on the common ones
  (sashiko); say that the statistics are device wide;
- patch 11: count the SA indexes of late deletion replies once the
  deletion request in flight settled (sashiko, Madhu);
- patch 12: stop queueing deletions once the PSP requests are quiesced
  for a reset, and don't cancel the PSP work on a soft reset (Madhu);
  ignore the late insertion replies during a reset (sashiko);
- patch 13: the timer of an insertion request is deleted under the lock
  which the next request is published with (sashiko);
- patch 14: the RX key allocation no longer fails when the SADB is full:
  the PSP core also calls it for RX rekeys, which need no SADB entry.
  The TX key of a new connection is refused instead (sashiko).

Testing, of both parts on next-queue/dev-queue:
- each patch built with W=1 (allmodconfig) with gcc, the last one also
  with clang and with gcc without CONFIG_INET_PSP: no warnings in idpf,
  libie, libeth and ixd, and no new kernel-doc warnings. checkpatch
  --strict only asks for blank lines between the new virtchnl2.h
  structures and their VIRTCHNL2_CHECK_STRUCT_LEN(), which would break
  the style of the file;
- tools/testing/selftests/drivers/net/psp.py between two hosts with
  Intel IPU devices (idpf PF, PCI ID 8086:1452), in both directions, on
  a kernel with CONFIG_PROVE_LOCKING: pass:24 fail:3 xfail:2 skip:23,
  no lockdep report. The 3 failures are the "tx-packets unchanged"
  checks of data_send_ipv6_exthdr: the PSP statistics of these devices
  are device wide (see Limitations), they also move without PSP traffic
  of the host. The other checks of these cases pass: the packets
  with extension headers are dropped and nothing reaches the peer. The
  skips are the IPv4 cases (no IPv4 on these hosts), PSP versions 1 to
  3 and kTLS, the xfails need netdevsim. The routes between these hosts
  have mtu 4220 and advmss 4108; advmss was raised to 4160 for the run,
  as data_mss_adjust fails otherwise since commit 3c6e29760c13 ("tcp:
  Subtract psp_sk_overhead() in __tcp_mtu_to_mss() and
  tcp_mss_to_mtu().");
- these hosts reach the network through a bond over the idpf netdev, so
  psp.py ran on the bond, with a local patch (not posted) which gives
  bonding a PSP device that forwards the PSP device ops to its slave;
- a local test which makes the CP rotate its master keys without a
  key-rotate request: the RX key allocation fails once with -EAGAIN, a
  connection survives one rotation and stops receiving after the second
  one, new connections work;
- after the tests, the TX keys inserted into the SADB were all deleted
  once their sockets were gone;
- with part 1 only, the hosts boot and negotiate the crypto offload,
  without a PSP device.

  An AI coding assistant was used to rework parts of the code and of the
  commit messages of this series after an internal review, and an AI
  code review tool (Sashiko) reviewed the series. I reviewed and tested
  all the changes.

[1] https://raw.githubusercontent.com/google/psp/main/doc/PSP_Arch_Spec.pdf
[2] https://docs.kernel.org/networking/psp.html
[3] https://patchwork.ozlabs.org/project/intel-wired-lan/list/?series=534361&state=*

Stan Iliev (14):
  libie: wipe copied small send buffers on release
  idpf: wipe mailbox send buffers on release
  idpf: make the mailbox workqueue visible in sysfs
  idpf: psp: add psp offload initialization
  idpf: psp: add support for crypto capabilities
  idpf: psp: add support for psp capabilities
  idpf: psp: add support for psp rx key allocation
  idpf: psp: add support for psp key rotation
  idpf: psp: add support for psp statistics
  idpf: psp: add psp tx key state
  idpf: psp: add support for psp tx key deletion
  idpf: psp: add psp work and tx key insertion completion
  idpf: psp: add support for psp tx key insertion
  idpf: psp: add psp tx key registration

 drivers/net/ethernet/intel/idpf/Makefile      |   2 +
 drivers/net/ethernet/intel/idpf/idpf.h        |  15 +
 drivers/net/ethernet/intel/idpf/idpf_lib.c    |   7 +
 drivers/net/ethernet/intel/idpf/idpf_main.c   |   5 +-
 drivers/net/ethernet/intel/idpf/idpf_psp.c    | 806 ++++++++++++++++
 drivers/net/ethernet/intel/idpf/idpf_psp.h    |  86 ++
 .../net/ethernet/intel/idpf/idpf_psp_def.h    | 188 ++++
 .../ethernet/intel/idpf/idpf_psp_virtchnl.c   | 866 ++++++++++++++++++
 .../ethernet/intel/idpf/idpf_psp_virtchnl.h   |  22 +
 .../intel/idpf/idpf_psp_virtchnl_def.h        |  24 +
 .../net/ethernet/intel/idpf/idpf_virtchnl.c   |  24 +-
 drivers/net/ethernet/intel/libie/controlq.c   |  28 +-
 include/linux/net/intel/virtchnl2.h           | 376 ++++++++
 13 files changed, 2440 insertions(+), 9 deletions(-)
 create mode 100644 drivers/net/ethernet/intel/idpf/idpf_psp.c
 create mode 100644 drivers/net/ethernet/intel/idpf/idpf_psp.h
 create mode 100644 drivers/net/ethernet/intel/idpf/idpf_psp_def.h
 create mode 100644 drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.c
 create mode 100644 drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.h
 create mode 100644 drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl_def.h


base-commit: 5bf8651d89590da0b489ff56250e2b8cd3aa0cc5
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

