Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBABB606A32D
	for <intel-wired-lan@archiver.kernel.org>; Sat, 19 Dec 2026 00:24:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Dg/yMe7d;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eQsrpSRA
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 472766100E;
	Sat, 19 Dec 2026 00:24:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4V74J8EEUqKy; Sat, 19 Dec 2026 00:24:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C7987606A2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797639849;
	b=rWUEJQlcbgseONvH+YCAMFweq8wcT8oANbkJhUgQWWNaCV5nSSGftwWSrfkRQ3wiOcjn
	 wDGWUhGIPpGbz7RanJ7U8L5RnWvk2I17PDzznL7xjtSNKJVwqbzMDmtEZ8VxioxljprtF
	 5AeD6HSh2lbWaUIRemlO9Zt86KFcofu3wGxXKPZjMq0+nqUBnqFxZYFcHmYSBAmInMLi3
	 Wngki7hvqdHm/r3mWvVkzHc/AwfIOGF6nvvEcJiBs3t+PKn1mcSebMUgFZxKILx4ppKfm
	 HMC0AtgTpdGXt4VeKQATPOVezLWfUGS8HrZRrag4nl37lJoPFL4WzkhjnPWtQYvZ8zQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797639849;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=QCtDgYCkGKRIJ0d+BLq9QNJqdOREvIgiEjCbQb74Rog=;
	b=S516qZUg4Ka/Cp05tx9sTVz+Ypp9ndSSAjBuD7+Za7mr8QfnWTUagEShXofhMDHyDpnZ
	 9JPHzpCdhyrO/WzlsFzABBF01EkfakVmLnmDpVpPa50tZSbLl113pJle9V0dJKsC7bQR4
	 wizPTiNKS7ydtJlTKGn/15VGQ7VX9lDqETSnN6mbFCsX9jnViYuGl1D+t8iNevKtfZIrp
	 tUo+Iq/DAs6SIoeuFAhRd47pzZEKkkWbpRhmcN44VrIJA92Q2WqJadXDWI1tW1gid3OqD
	 Kqif4yCYe/8hLZqUxo/xmWEDRabEv+rOA43dMZMEbtRccX4JuaShtDez/FabG1Ngd4A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797639849;
	bh=QCtDgYCkGKRIJ0d+BLq9QNJqdOREvIgiEjCbQb74Rog=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Dg/yMe7d5aaX8IAW0vx7lMW7hgrjQhRsKbhuQK5KGdd7cnuEVq66bk41/LLu4otjI
	 mcZmmU4HRX+w3pt0Dg6RdcxUIT1aQDe1bUgYyUQ4kjjDRyKO4SRg0KhR3lOMTeWb69
	 q82pN84mJW7qrnfN1VgJfG5U6+3JNiyDSsHEX1MM7Fwja2jBfcjpEX8IEMKRQWd7Yy
	 kIKuVfE9LvklxDqRMLDPRV4EkhTO4rsCQWu6U3h7ysy1/TBLrvbONbQQbj0kcyN4zx
	 Ajgx4C4VWtNrDEFW/dN5ITYpMheg+uxe3a4jPmbwsoiDodblhU9Dfdw+A6SkPQhqPq
	 VFIoNkemwx7vA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C7987606A2;
	Sat, 19 Dec 2026 00:24:09 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id D677A30A
 for <intel-wired-lan@lists.osuosl.org>; Sat, 19 Dec 2026 00:24:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id C859B402B0
 for <intel-wired-lan@lists.osuosl.org>; Sat, 19 Dec 2026 00:24:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LlcOWjYqVW73 for <intel-wired-lan@lists.osuosl.org>;
 Sat, 19 Dec 2026 00:24:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 0405940070
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=198.175.65.20
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.20;
 helo=mgamail.intel.com; envelope-from=konstantin.ilichev@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=eQsrpSRA
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0405940070
 for <intel-wired-lan@lists.osuosl.org>; Sat, 19 Dec 2026 00:24:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797639848; x=1829175848;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=QCtDgYCkGKRIJ0d+BLq9QNJqdOREvIgiEjCbQb74Rog=;
 b=eQsrpSRArTZMKVMcTuQSWhKwab3nTZ0nfWRbfm8UFSQHQKJ/u4EjE45J
 MUE1IM8gYSkMIt804MfWsTr37ubz7wM5Nbw+7fqqlbX8q+hSAqZMVqnYU
 vhTlMa4F4ATnlGhSZaXiN+z6pmVp3JCv2eHkP+64kfa+oRqgSvaZxe8xz
 u7Y+X/rD0JHEJI5ITke1hUUbnwA8iftd3SJCZBYRiyGqVP3e2ijXvxkMi
 qvEPDS/7YvZ0gxPErxXKaWBBV1V8l2QThlytc8lwuM706vMHBPzISipV/
 cFNMePEUQ5S82mMqO14W6RI+q5ANpYi4CkLtvgWN0ZkK9ElVgKBJdGVQZ w==;
X-CSE-ConnectionGUID: lLPe3SMDRDSqm0qXoq9BAQ==
X-CSE-MsgGUID: 60KATbo1S0OBOsfbcsORDA==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6854827"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6854827"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 16:24:07 -0800
X-CSE-ConnectionGUID: HnJSTiAvS+Ol1MicWz+oUA==
X-CSE-MsgGUID: eAwi6onxR+GjNPHzS6xJCw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; d="scan'208";a="18665766"
Received: from gklab-003-005.igk.intel.com ([10.91.173.16])
 by fmviesa006.fm.intel.com with ESMTP; 18 Dec 2026 16:24:05 -0800
From: Konstantin Ilichev <konstantin.ilichev@intel.com>
To: intel-wired-lan@lists.osuosl.org
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 aleksander.lobakin@intel.com, przemyslaw.korba@intel.com,
 aleksandr.loktionov@intel.com, samuel.salin@intel.com,
 Konstantin Ilichev <konstantin.ilichev@intel.com>
Subject: [PATCH iwl-net 0/5] idpf: fix Tx completion, reset and PTP issues
Date: Sat, 19 Dec 2026 01:23:54 +0100
Message-ID: <20261219002359.3255522-1-konstantin.ilichev@intel.com>
X-Mailer: git-send-email 2.47.3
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series collects five fixes for issues in the idpf driver:

1. Use the correct completion descriptor stride for queue-based Tx
  scheduling. The current stride skips descriptors and can lead to
  reads beyond the completion ring.

2. Clear a stale Tx queue array pointer after a soft reset. If queue
  allocation fails during reopen, the stale pointer can lead to a double
  free or, with XDP enabled, a use-after-free.

3. Serialize PHC cache updates with clock changes. A worker can otherwise
  publish a pre-change PHC value after a clock adjustment, potentially
  causing incorrect timestamp extension.

4. Order split-queue Tx completion field reads after the generation check.
  This relies on the device publishing completion data no later than the
  generation bit.

5. Read the XDP Tx completion descriptor as one 32-bit word on big-endian
  systems, avoiding a mixture of fields from different generations. This
  assumes a consistent descriptor value when the new generation bit is
  observed.

The issues were found through static code analysis with the assistance of
GitHub Copilot. None has been observed on hardware, and the fixes have not
been tested on hardware.

For patch 5, a powerpc64 big-endian object build with Clang 20 generated
the same polling instructions before and after the change.

The fixes address separate issues. Patch 4 is based on patch 1 because both
modify the Tx completion cleanup path.

Konstantin Ilichev (5):
  idpf: fix completion descriptor stride for queue scheduling
  idpf: fix stale Tx queue array pointer after soft reset
  idpf: serialize PHC cache updates with clock changes
  idpf: order splitq Tx completion reads in idpf_tx_clean_complq()
  idpf: read XDP Tx completion descriptor as one word on big-endian

 drivers/net/ethernet/intel/idpf/idpf_lib.c  |  5 +-
 drivers/net/ethernet/intel/idpf/idpf_ptp.c  | 83 +++++++++++++++++----
 drivers/net/ethernet/intel/idpf/idpf_ptp.h  |  4 +
 drivers/net/ethernet/intel/idpf/idpf_txrx.c | 38 ++++++----
 drivers/net/ethernet/intel/idpf/xdp.c       |  5 +-
 5 files changed, 100 insertions(+), 35 deletions(-)

-- 
2.47.3

