Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FAEF606A31C
	for <intel-wired-lan@archiver.kernel.org>; Mon,  7 Dec 2026 19:45:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=z+8j5Ybd;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=evFr4NLm
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7B5D3405CF;
	Mon,  7 Dec 2026 19:45:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cMWWI10H6ez9; Mon,  7 Dec 2026 19:45:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C5EF8405C5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796672756;
	b=sOuakOemrAtsdjJF93diQ3MEnWKBtRY/j2ccB8VHdTuW0X3nrAuE+FLIg5xAaTLmJU4v
	 pFC9btNzMZXTlWmAiNFYQo6oQiFXEn+5QMkmJ8q+WjA9/o34jtzVaYsc2fQ71uZPz0buH
	 g5mWyqxpw/XQEu9mN5iKKOobh3bmWoTN70Ta8tNxso9OMLgpqmLO2BFbD0kgeVgQ2xOh+
	 S3m4zEkNNuI9X14EF3rEs2qPzfY/IKcwNIV6w4I9VXeMhLQzV21HVeRaDRwNycYvkxCRr
	 TeS3YsCyB2VCjWeMoevFC5MUDnup73cfx/R+QB6Xg5XYwovXmPTF/Zpg2Kl5i4hIg6w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796672756;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=kng8V49qm21X3ZmIiJkaIFFCKNGctBsPHVPL3roea08=;
	b=Vg4kvwudnPor5WbYbXwKSVWgC8//5lRulFt3v4rC1M03TFPiiyQSCAJXHxQtjGvgftRW
	 0cDfdFLse7CasyPELjWo5xQ+eDcB+vgHyA3fqH+BlZAf2WF1Y0+iGjGTU24rLEFe9t2Ke
	 YJo2Z14Us41b45/o8P9YVjnX7zxLBoJPDwEo9gBx8f7SjdQSXivDg0GVy4nZcebaKJru9
	 NqyfIZWrud9Zjtxv814XA7gRftpsdh6j8HyAp7iNyQglbPPJVeSY0pzWpgqCW78X1w4KW
	 nnRLWMqA6UcrhkfRjdi8U/+tflMmX14U1BToKFv3dQp/BezepaMJBRn379F6W4wsh5A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796672756;
	bh=kng8V49qm21X3ZmIiJkaIFFCKNGctBsPHVPL3roea08=;
	h=From:To:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=z+8j5YbdGEpMvU0GB1kikAwS06PnpOdHccqcARRuTYbzK0v/1bLahPBsYpIxJJ8aB
	 f7fdyw46eeIn9S7vJEuk/A0rGWA60xzV4+WLYvwp3ZvpCQnZ33L0S2CZvci8fW3P5P
	 FtNnwfhSFqRFBgL2JiqVzqxXXhumfDaBRKV32QVdWzAAAvPUuUpmuiEuGi0MzlqpfZ
	 j8vVncfq/+S3ap4ibDrUVgXSkZFYNWcKr26qTJx1Q4fO1nzwg1EeOJ3bzL/S59l1dP
	 bDOjv0SV8XcE5QCo3FVd7BaRwC8nSk33MumEd5SqFjtMQHBlz1haWDFPZs+fCwEoRC
	 5dExP3ePNtzSw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C5EF8405C5;
	Mon,  7 Dec 2026 19:45:56 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id BCEAB372
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 19:45:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id AEB554017C
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 19:45:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jlk7qptUe64p for <intel-wired-lan@lists.osuosl.org>;
 Mon,  7 Dec 2026 19:45:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A2F8A400F1
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=192.198.163.12
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.12;
 helo=mgamail.intel.com; envelope-from=joshua.a.hay@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=evFr4NLm
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A2F8A400F1
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 19:45:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796672755; x=1828208755;
 h=from:to:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=kng8V49qm21X3ZmIiJkaIFFCKNGctBsPHVPL3roea08=;
 b=evFr4NLmxZO9/eQvK09eVNQavD440XipAX5EMF33Vixvya/e4/7iqRjn
 p3OTyMWafk1HbDRALsmG76q2q69+1ZgWCgqo+qCovQf71SGuvsv0hOMfD
 0fZ1ZT4r+LSm69u8xoZPIORWTHx/5SiFDLAwBTQ0U9+uDPEoZKH8LNu0+
 JOwaGVYdb8mjjxECq0sMtMQ+QYibm/LyjOrDsgxC0p7akhzrdXetCT7ID
 UX3TVtDkrTCwzajvNiIvO9wPXO4aFBHWoeDfRNICItUbF9sF1MupHAqDS
 6IpVcXVp2uomueGaVL0nYiaXNKgFDWVCtJyNvnQEFyS/rBGWcwqJv3x1b g==;
X-CSE-ConnectionGUID: EJ9gQQGaTDuu/0ZL5aL7Xg==
X-CSE-MsgGUID: JL9mbGYqQlKpefjOOPih1w==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5499534"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5499534"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 11:45:54 -0800
X-CSE-ConnectionGUID: VtouxI46Q6ORcFwtxgwb0g==
X-CSE-MsgGUID: QrNjtM8eSUiPfrv0+zpAaA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14839045"
Received: from dcskidmo-m40-v2.jf.intel.com ([10.166.80.33])
 by fmviesa005.fm.intel.com with ESMTP; 07 Dec 2026 11:45:54 -0800
From: Joshua Hay <joshua.a.hay@intel.com>
To: intel-wired-lan@lists.osuosl.org
Subject: [[PATCH iwl-net 0/2] idpf: fix vector exhaustion and hardcoded queue
 limits
Date: Mon,  7 Dec 2026 11:44:09 -0800
Message-ID: <20261207194411.262917-1-joshua.a.hay@intel.com>
X-Mailer: git-send-email 2.49.0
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_NONE,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When idpf is loaded on a high core count system, interface bring up
might fail either because of vector exhaustion or because the driver is 
trying to manage more queues than it was hardcoded to handle.  This
series increases the minimum vector requirement and gracefully fails if
not enough vectors are available. It also removes hardcoded queue limits
and uses the values provided by the firmware.

The first patch addresses an issue where the first vport to come up can
hog all of the vectors. Previously, one vector was left for the
remaining default vports, but the NOIRQ vector was not accounted for.
It would grab the last vector and leave none for the data queues,
resulting in a divide by zero when the driver tried to calculate how
many queues per vector.

The second patch addresses an issue where either the
netif_get_num_default_rss_queues returns more than or the user requests
more than than hardcoded limit (assuming control plan also provided more
vectors). The queue register and ID arrays were capped at 256, meaning
the extra queues would not be configured with their registers and IDs
properly, thus failing initialization.

Joshua Hay (2):
  idpf: bump req minimum vectors and fail gracefully if not available
  idpf: remove hardcoded max queue limits

 drivers/net/ethernet/intel/idpf/idpf_lib.c    | 11 +++-
 drivers/net/ethernet/intel/idpf/idpf_txrx.c   | 26 ++++++++
 drivers/net/ethernet/intel/idpf/idpf_txrx.h   | 11 ++--
 .../net/ethernet/intel/idpf/idpf_virtchnl.c   | 60 +++++++++++++++----
 4 files changed, 86 insertions(+), 22 deletions(-)

-- 
2.49.0

