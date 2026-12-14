Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5451B606A31D
	for <intel-wired-lan@archiver.kernel.org>; Mon, 14 Dec 2026 18:12:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=ZERJsoz5;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YSMdKMgA
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2993E80C4D;
	Mon, 14 Dec 2026 18:12:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9t7_5brN6_MY; Mon, 14 Dec 2026 18:12:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1264480BDF
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797271949;
	b=HmcHfo34Wr9KxD5WdC0og46CcZ4visALHvU1P6rV4WuVKnRGR0Ce1XsElPt8aJ+CO1FP
	 9ONJkeS+ftgQ+e2nTFN6xm84J2Z1BtT6PYWbmRLv3AOAdBiysff+AC+/Cc8dOrHpVTY3/
	 mY90yhUv6/olGBYbsiorA8kOD8AfI+3leaKPPUhDRT0hHWjjV4Zec+pt4llvic3bHnFmb
	 JYF3X01Uq2Rpv8cy0NWFk/iSD5xxY9lbuJHRLBB53iesjvIfnWwZcgrFF/A7MaQ92CAL/
	 iiV9a/r+fshw0ZL5D6JNnvYdHDnr6YjwmF3SeqAa4G/fgIOqjy4M65co0NOhaI1q77Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797271949;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=lNjGRwa+oByClRjXNx6qG/ylgJcdqt2AAVz1oAHcJEs=;
	b=mSqCU736dYYXJewSnQzmR8klmw7ztZ98HGRNN88E/w8rPIAcPojbK5etI3RfNOg7DIrC
	 SBNG2gfeM+YWxyL+y69xBZZqPu74yDjzSOq+CrtdHcnbFvP+ehu4gBX5C5/rQcDe8js7W
	 BUmwTgXXmZfsk3kKe+5+rfEysBBgXSGYlBJ9QQQLp3hFpwpUWxQIbHHdgSQv2NStkbUe7
	 pQHmSgMpI4uXyNuKFch1JqCHsAnj0pRcf4IwD305p9OKHDte0tNjkiOOFhSXV8xz3aFPW
	 duClWXQ0QX2LVsE8NugSovZFRPOteEDx2/QS6AqJOPAQgXMdTZlX2izWdKaXfRo5hYw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797271949;
	bh=lNjGRwa+oByClRjXNx6qG/ylgJcdqt2AAVz1oAHcJEs=;
	h=Date:Subject:From:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=ZERJsoz50pLWlKp25xfTzjgm4l+6SKKGlXP361wfTCkrz/m396IPLeYWyV8LKmXey
	 +sqPSOtkLdah5MOwF93cZfLturjYdrc41BsVo0kZf4NiWu1svOE9I/60sesImKdIwt
	 wr2VZCbX8aIDvkfjv3/30aWjBZUtmoL4thHrytSqoP82GgHQ200AIGfK/YtYNXYjoG
	 sqSNGedwpHNpD36A08+WWnDx4hsm9BYWsI8lGYnvCYKK2hhqdje1FyRH7JMtCAmW3r
	 WbqC2YQKpp0kAEUWefpMPGrUDM775bRxbCUW0kw/iR78jWHX6yIntE8E0CrfWDszcu
	 QjOKdrJqcqVBg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1264480BDF;
	Mon, 14 Dec 2026 18:12:29 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 34D914AB
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 18:12:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 26B86606D9
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 18:12:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IGqAWrifpJOZ for <intel-wired-lan@lists.osuosl.org>;
 Mon, 14 Dec 2026 18:12:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6522160678
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::245"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::245; helo=mail-oi1-x245.google.com;
 envelope-from=3itegawckd8w096yw9ay66y3w.u6405bw3-e09wv-3s530aba.6ac6a3.69y@flex--irogers.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=google.com header.i=@google.com
 header.a=rsa-sha256 header.s=20260707 header.b=YSMdKMgA
Received: from mail-oi1-x245.google.com (mail-oi1-x245.google.com
 [IPv6:2607:f8b0:4864:20::245])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6522160678
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 18:12:26 +0000 (UTC)
Received: by mail-oi1-x245.google.com with SMTP id
 5614622812f47-4f8281066c4so4665845b6e.2
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 10:12:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797271946; x=1797876746; darn=lists.osuosl.org;
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=lNjGRwa+oByClRjXNx6qG/ylgJcdqt2AAVz1oAHcJEs=;
 b=YSMdKMgAsmYSFsRY/+dvhN8HsX5aTMyqEURJ8XqyW5x4VPojRKbxCCeBNd/4PH9EHr
 IUhRqmN0/WK7TZAQPB/mf1b6GNPuo91ctQk+K3W6FUPvqNGCRr4tBF+I5NKxBbGdjDYF
 XEHDwux8LjMUtido7TWZg+TiVNqSQK+tN9BG+0kI+yfgoMIoPhO56itkGkudd6pUByby
 rmQmUhOFMU1vWh7TsC2wV6mB1vrQaFI4Kgb4VvPmTqvFdw0AURospCB1+sRjNL37lUsU
 Y7fuXta68ZVbX29KqJBgKzOOcjP2FQd+Xg+bIE0P/nEvISMqmAo+lHY6pnEEzyd3pexX
 056A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797271946; x=1797876746;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lNjGRwa+oByClRjXNx6qG/ylgJcdqt2AAVz1oAHcJEs=;
 b=C0B8rVhLEq+LDsjFEhqmnqOBom6Xd5eOpWbtZUP+DN1jdveELU0jVSgtHEtZcy7XZl
 8gbqfUxlhJ+S0bfI7ugtomU4774Ogi+uwviB5J9UxHBQY6jXncxzA+EZe/ke/SAnOqaf
 Pw9ewpXS5BUN16t9akfVnS+acVBa1vFaKIc96yDo91LqFxft7+96wnG/b8+yeYVfI7FA
 QK87Yi27E1VI4EvTj5OtGCyhNK5YpnanSzhhskb2sopXpaMlnl+Zpype2/P790KDU88T
 65H1bPlrqV3elgw4nB99/igp1SOG9EpjqMXK7EHm3ZL11hiayI4yhfiOSnPLWJwkS1j1
 A1HA==
X-Forwarded-Encrypted: i=1;
 AL+hErHLQ6pjQdkQoyOw3pupEYxnob03RKMQ9iGDQNk2NhIe9qKjGc+RlnWOMS9YCpFKB3EX8smgxBW/4O+7kf4q23I=@lists.osuosl.org
X-Gm-Message-State: APuU4Z+kdhVWBZTPMpM8NEBmPrj70QPfTlfqUAMDpgQYdTxqToD2WVqB
 JW/iSSfY20aTu5naDbAQAXdF7fDilkD5R1Z2oDbzVyVvnglb1U9n6qLAGszibul9KTP8Urjbjkk
 bjvbiiXcVmg==
X-Received: from oaus7-n1.prod.google.com
 ([2002:a05:6870:4347:10b0:44a:e407:f031])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:15a9:b0:4f4:6421:5efe
 with SMTP id 5614622812f47-57fedcc2bc3mr8320071b6e.36.1797271945625; Mon, 14
 Dec 2026 10:12:25 -0800 (PST)
Date: Mon, 14 Dec 2026 10:12:19 -0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214181219.525367-1-irogers@google.com>
Subject: [PATCH iwl-net] ice: fix stack-use-after-scope of temp in
 ice_sched_add_nodes_to_layer()
From: Ian Rogers <irogers@google.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: llvm@lists.linux.dev, intel-wired-lan@lists.osuosl.org, 
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Ian Rogers <irogers@google.com>, stable@vger.kernel.org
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In ice_sched_add_nodes_to_layer(), `u32 temp` is declared inside the
`while (*num_nodes_added < num_nodes)` loop body, but its address is
stored in the outer-scope `first_teid_ptr` when advancing to a sibling
parent node:

    if (num_added)
        first_teid_ptr = &temp;

At the end of the loop iteration, `temp`'s lifetime ends, so on the
next iteration ice_sched_add_nodes_to_hw_layer() ->
ice_sched_add_elems() writes through `first_teid_ptr` to an out-of-scope
stack object, which is undefined behavior under C object lifetime rules.

Hoist `u32 temp;` out of the `while` loop so its lifetime covers all
iterations of the loop.

This issue was discovered by Clang's -Wlifetime-safety-use-after-scope
warning on an x86_64 allyesconfig build (audited with AI assistance).
Intel E800 hardware is not available, so it was validated in QEMU
(x86_64 + KASAN/UBSAN, with ice_sched.o built with
-fsanitize-address-use-after-scope) using a temporary KUnit harness
that mocks AQ add/query helpers to exercise the sibling-parent spill
path: disassembly confirmed `temp` was 0xf8-poisoned at loop-body exit
before the patch and stays live across all iterations after the patch,
with multi-parent node addition passing cleanly (no kernel selftests
cover this driver path).

Fixes: 7fb09a737536 ("ice: Modify recursive way of adding nodes")
Cc: stable@vger.kernel.org
Signed-off-by: Ian Rogers <irogers@google.com>
---
Gemini helped audit the warning and draft the patch.

 drivers/net/ethernet/intel/ice/ice_sched.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_sched.c b/drivers/net/ethernet/intel/ice/ice_sched.c
index a5c7a4e1ceba..befca4e49377 100644
--- a/drivers/net/ethernet/intel/ice/ice_sched.c
+++ b/drivers/net/ethernet/intel/ice/ice_sched.c
@@ -1069,11 +1069,11 @@ ice_sched_add_nodes_to_layer(struct ice_port_info *pi,
 	u32 *first_teid_ptr = first_node_teid;
 	u16 new_num_nodes = num_nodes;
 	int status = 0;
+	u32 temp;
 
 	*num_nodes_added = 0;
 	while (*num_nodes_added < num_nodes) {
 		u16 max_child_nodes, num_added = 0;
-		u32 temp;
 
 		status = ice_sched_add_nodes_to_hw_layer(pi, tc_node, parent,
 							 layer,	new_num_nodes,
-- 
2.56.1.987.g2ec0ab4260-goog

