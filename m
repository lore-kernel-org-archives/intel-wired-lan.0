Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16B7F606A323
	for <intel-wired-lan@archiver.kernel.org>; Wed,  2 Dec 2026 12:50:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=nZf/Wm4R;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aER+qKvc
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id EBF9580E7F;
	Wed,  2 Dec 2026 12:50:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3aL8083gwZ1V; Wed,  2 Dec 2026 12:50:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E4DE780E9B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796215816;
	b=ndno8wSuDEjQMT2HObvr26MJ+x9PVlic2QGmdGJi4LkJ4LbiJk32tV5iWk1KZLdaClol
	 /eJg2lqwJDeZSjLhCqe/wGquMu+i6MjsWM/zASZSBP99DKBeoV5te4/zBOnmExopXiDZQ
	 QtmzM7/21H8YVLCOhUyA7Z/7wWnTRX3h+Dkwhd+QfreAiaV0icWrI5rYXnHCFEMj8IOHD
	 ogqOg8gQSfSVrmMJLcSZJ8DkduNBmfb05K2LlZpXIFWoKbnzz6gpQiBX0X5HIUk73Lgv8
	 THMBJKHfwl28qmaDZ2ptBw4Sa6vrxH/mUdKJ0/w2+W3LKhfQ6cik8MIisUnJ6gqj/Ag==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796215816;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=zyqKd+DyZsGQm+YDXOE+CCPQ/pTP6hb4XOC75R3wO+k=;
	b=qq7QT4RT/fNjAsnH8ZihuEsNX/ojXgQPeRP1JyReSRcIirG/yr1LZ0AsezZDWB80JOna
	 WkEMeM7cD/QPu5wGg3l6dfZ7wld1ri2X3GUBPqg7Eoj0nTePTavc7BWJHeMSSnbYlv6tz
	 7v/kj+UcNxe5WPoH85uZ+/ENVAJlsfEPems3fXvkjYk1iseCN1C+2YrTez2rhmMSgXn7n
	 lYe/1iUedJGNL2EfjmK+drzUoTZiy6QO2aNXTRlvwkVIouRnQ5X7OX8xNbIpCSZWmYpSv
	 bprUgJlAU2cXRvxlHZa+8bGgMmeRputBDROLTy1MyC0Nivp3EMlYsYmArJqhwBEiuQw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796215815;
	bh=zyqKd+DyZsGQm+YDXOE+CCPQ/pTP6hb4XOC75R3wO+k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=nZf/Wm4RwbyYUV01iuELB7GuPe3kjZ2iUCAGZUr53Y37VfHcis3iZ3PbvZV1XgktX
	 SCAwdyy8iPBIovkm0kFpBVmAm+x5LxKJWgPoXacqXJtVyeYiqPvSXZThRd2+lGc+ch
	 OtT+lkBPconexU3thmCmpeP2I0a+LZzzckwKwBqQ+hqbIn9cPnkU9f90JoQynsQtZf
	 ZFRD5bcp1cc2QY3wDjz/Rj0ubVs4m+MgyQFOK/SoJDnGhLPkGB5CAvcFZpSxOdglXA
	 0Jcb808xrLh3gQATYD25P+62Wz4+FPEgdHzxXmQx9RyLDAFW5k1tVDcSJcCsXhWoUJ
	 +7Kq/5UHqqdLA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E4DE780E9B;
	Wed,  2 Dec 2026 12:50:15 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id BCEB03D9
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 12:50:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id AF7586078F
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 12:50:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qDCDSB1xLSPs for <intel-wired-lan@lists.osuosl.org>;
 Wed,  2 Dec 2026 12:50:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 76B4D606C2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=198.175.65.12
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.12;
 helo=mgamail.intel.com; envelope-from=przemyslaw.kitszel@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=aER+qKvc
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 76B4D606C2
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 12:50:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796215814; x=1827751814;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=zyqKd+DyZsGQm+YDXOE+CCPQ/pTP6hb4XOC75R3wO+k=;
 b=aER+qKvc45WWWJVyHIHjeMXb1xkTGTWnP/3xnpXHGAjot1i4Gmhqs8bA
 e/c5KHMBVtycx4pLa+feBGf0yTKVqedLi+ZYeLDtyYfc1up97rVWEyKsc
 5WWzbhv8wQS1UAO2u6nWFskNomIyYy8feCT4yNfp/K/QxIkywRxsnuQ4w
 12GNyXkcivWgD1a1vnHrKsj0Z4znMDGrfWfPGxXPaeI86zVnwe2pa7CH0
 RcxtNxjR/WA4dbmeY886fgm6n6AgVbnpggqoJY5s7AXPfOilbmZmxwsc6
 BCYP8Eiu88JonPABA8iMw6RejROWjfz7ttUH630lwzVsAUbEqd+zdl5T9 Q==;
X-CSE-ConnectionGUID: PyqZ8CydR+C47SFErwm5gg==
X-CSE-MsgGUID: jucS7H4ITaSjf2l2kHH9Bw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5052245"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5052245"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 04:50:13 -0800
X-CSE-ConnectionGUID: o2kTzIv3RtCsbGT1Gv9dvA==
X-CSE-MsgGUID: xXwNIWAvTcSD7EPp/D2jsw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="15168171"
Received: from irvmail002.ir.intel.com ([10.43.11.120])
 by fmviesa012.fm.intel.com with ESMTP; 02 Dec 2026 04:50:08 -0800
Received: from pkitszel-desk.tendawifi.com (unknown [10.245.245.159])
 by irvmail002.ir.intel.com (Postfix) with ESMTP id 68DBA2FC52;
 Wed,  2 Dec 2026 12:50:05 +0000 (GMT)
From: Przemek Kitszel <przemyslaw.kitszel@intel.com>
To: netdev@vger.kernel.org, pabeni@redhat.com, willemb@google.com,
 donald.hunter@gmail.com, jiri@resnulli.us
Cc: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 horms@kernel.org, andrew+netdev@lunn.ch, Petr Oros <poros@redhat.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>
Subject: [PATCH net 3/3] devlink: make room for many nested instances in a dev
 message
Date: Wed,  2 Dec 2026 13:48:03 +0100
Message-ID: <20261202124956.18277-4-przemyslaw.kitszel@intel.com>
X-Mailer: git-send-email 2.51.1
In-Reply-To: <20261202124956.18277-1-przemyslaw.kitszel@intel.com>
References: <20261202124956.18277-1-przemyslaw.kitszel@intel.com>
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A DEVLINK_CMD_GET reply, and a DEVLINK_CMD_NEW/DEL notification, carry
the handle of every devlink instance nested in the described one. Each
handle takes about 40 bytes, 8 more with a netns id, so
NLMSG_DEFAULT_SIZE, below a page, fits only ~80 of them. Then the reply
fails with -EMSGSIZE, and the notification is dropped. A dump skb of
NLMSG_GOODSIZE has the same limit, and there it is silent: an instance
that does not fit in an empty skb ends the dump, so it and all the
instances after it are missing from the output.

ice nests the devlink of each subfunction in the devlink of its PF, and
their number is limited only by the HW resources. In a separate series,
I plan to nest there also the devlinks of up to 256 VFs.

Add the size of the nested handles to NLMSG_DEFAULT_SIZE for the reply
and the notification. For the dump, start with min_dump_alloc set to the
biggest needed size among the instances, and raise it when an instance
does not fit, so the next dump skb has room for it. Count the dump size
from 512 bytes, not from NLMSG_DEFAULT_SIZE, as the rest of the message
takes ~300 bytes: a dump skb over a page is truncated by readers with a
page-sized buffer, like iproute2 (ENOSPC). When an instance still does
not fit in an empty skb, e.g. as it got more nested instances during the
dump, fail the dump with -EMSGSIZE instead of ending it. Do that for all
devlink dumps.

Fixes: f43e3be662e6 ("ice: allocate devlink for subfunction")
Reported-by: Petr Oros <poros@redhat.com>
Closes: https://lore.kernel.org/netdev/20261126094321.40071-1-poros@redhat.com
Signed-off-by: Przemek Kitszel <przemyslaw.kitszel@intel.com>
---
 Documentation/netlink/specs/devlink.yaml |  1 +
 net/devlink/devl_internal.h              |  2 +
 net/devlink/netlink_gen.h                |  1 +
 net/devlink/core.c                       | 13 +++++++
 net/devlink/dev.c                        | 48 +++++++++++++++++++++---
 net/devlink/netlink.c                    | 14 ++++++-
 net/devlink/netlink_gen.c                |  1 +
 7 files changed, 73 insertions(+), 7 deletions(-)

diff --git a/Documentation/netlink/specs/devlink.yaml b/Documentation/netlink/specs/devlink.yaml
index 4706de628392..5ff809eb6d44 100644
--- a/Documentation/netlink/specs/devlink.yaml
+++ b/Documentation/netlink/specs/devlink.yaml
@@ -1486,6 +1486,7 @@ operations:
             - dev-stats
             - nested-devlink
       dump:
+        pre: devlink-nl-get-pre-dumpit
         reply: *get-reply
 
     -
diff --git a/net/devlink/devl_internal.h b/net/devlink/devl_internal.h
index 798e707002b9..ba3798fee416 100644
--- a/net/devlink/devl_internal.h
+++ b/net/devlink/devl_internal.h
@@ -149,6 +149,7 @@ void devlink_rel_nested_in_notify(struct devlink *devlink);
 int devlink_rel_devlink_handle_put(struct sk_buff *msg, struct devlink *devlink,
 				   u32 rel_index, int attrtype,
 				   bool *msg_updated);
+size_t devlink_rel_devlink_handle_size(u32 rel_index);
 
 /* Netlink */
 struct devlink_nl_ctx {
@@ -231,6 +232,7 @@ static inline int devlink_nl_put_u64(struct sk_buff *msg, int attrtype, u64 val)
 
 int devlink_nl_put_nested_handle(struct sk_buff *msg, struct net *net,
 				 struct devlink *devlink, int attrtype);
+size_t devlink_nl_nested_handle_size(struct devlink *devlink);
 int devlink_nl_msg_reply_and_new(struct sk_buff **msg, struct genl_info *info);
 
 static inline bool devlink_nl_notify_need(struct devlink *devlink)
diff --git a/net/devlink/netlink_gen.h b/net/devlink/netlink_gen.h
index 99ccacc693b7..9f0b1d653961 100644
--- a/net/devlink/netlink_gen.h
+++ b/net/devlink/netlink_gen.h
@@ -43,6 +43,7 @@ void
 devlink_nl_post_doit_parent_dev_optional(const struct genl_split_ops *ops,
 					 struct sk_buff *skb,
 					 struct genl_info *info);
+int devlink_nl_get_pre_dumpit(struct netlink_callback *cb);
 
 int devlink_nl_get_doit(struct sk_buff *skb, struct genl_info *info);
 int devlink_nl_get_dumpit(struct sk_buff *skb, struct netlink_callback *cb);
diff --git a/net/devlink/core.c b/net/devlink/core.c
index 9b844e0c1bd2..b565db8ec793 100644
--- a/net/devlink/core.c
+++ b/net/devlink/core.c
@@ -252,6 +252,19 @@ int devlink_rel_devlink_handle_put(struct sk_buff *msg, struct devlink *devlink,
 	return err;
 }
 
+size_t devlink_rel_devlink_handle_size(u32 rel_index)
+{
+	struct devlink *rel_devlink;
+	size_t size;
+
+	rel_devlink = devlink_rel_devlink_get(rel_index);
+	if (!rel_devlink)
+		return 0;
+	size = devlink_nl_nested_handle_size(rel_devlink);
+	devlink_put(rel_devlink);
+	return size;
+}
+
 void *devlink_priv(struct devlink *devlink)
 {
 	return &devlink->priv;
diff --git a/net/devlink/dev.c b/net/devlink/dev.c
index b7e5aebf13be..07fad82d9e1c 100644
--- a/net/devlink/dev.c
+++ b/net/devlink/dev.c
@@ -156,6 +156,21 @@ static int devlink_nl_nested_fill(struct sk_buff *msg, struct devlink *devlink)
 	return 0;
 }
 
+static size_t devlink_nl_dev_msg_size(struct devlink *devlink, size_t size)
+{
+	unsigned long rel_index;
+	void *unused;
+
+	xa_for_each(&devlink->nested_rels, rel_index, unused)
+		size += devlink_rel_devlink_handle_size(rel_index);
+	return size;
+}
+
+static size_t devlink_nl_dev_dump_size(struct devlink *devlink)
+{
+	return devlink_nl_dev_msg_size(devlink, 512);
+}
+
 static int devlink_nl_fill(struct sk_buff *msg, struct devlink *devlink,
 			   enum devlink_command cmd, u32 portid,
 			   u32 seq, int flags)
@@ -207,7 +222,8 @@ static void devlink_notify(struct devlink *devlink, enum devlink_command cmd)
 	if (!devlink_nl_notify_need(devlink))
 		return;
 
-	msg = nlmsg_new(NLMSG_DEFAULT_SIZE, GFP_KERNEL);
+	msg = nlmsg_new(devlink_nl_dev_msg_size(devlink, NLMSG_DEFAULT_SIZE),
+			GFP_KERNEL);
 	if (!msg)
 		return;
 
@@ -226,7 +242,8 @@ int devlink_nl_get_doit(struct sk_buff *skb, struct genl_info *info)
 	struct sk_buff *msg;
 	int err;
 
-	msg = nlmsg_new(NLMSG_DEFAULT_SIZE, GFP_KERNEL);
+	msg = nlmsg_new(devlink_nl_dev_msg_size(devlink, NLMSG_DEFAULT_SIZE),
+			GFP_KERNEL);
 	if (!msg)
 		return -ENOMEM;
 
@@ -240,13 +257,34 @@ int devlink_nl_get_doit(struct sk_buff *skb, struct genl_info *info)
 	return genlmsg_reply(msg, info);
 }
 
+int devlink_nl_get_pre_dumpit(struct netlink_callback *cb)
+{
+	struct net *net = sock_net(cb->skb->sk);
+	struct devlink *devlink;
+	unsigned long index;
+
+	/* no instance lock, the size is only a hint for the first dump skb */
+	devlinks_xa_for_each_registered_get(net, index, devlink) {
+		cb->min_dump_alloc = max(cb->min_dump_alloc,
+					 devlink_nl_dev_dump_size(devlink));
+		devlink_put(devlink);
+	}
+	return 0;
+}
+
 static int
 devlink_nl_get_dump_one(struct sk_buff *msg, struct devlink *devlink,
 			struct netlink_callback *cb, int flags)
 {
-	return devlink_nl_fill(msg, devlink, DEVLINK_CMD_NEW,
-			       NETLINK_CB(cb->skb).portid,
-			       cb->nlh->nlmsg_seq, flags);
+	int err;
+
+	err = devlink_nl_fill(msg, devlink, DEVLINK_CMD_NEW,
+			      NETLINK_CB(cb->skb).portid,
+			      cb->nlh->nlmsg_seq, flags);
+	if (err == -EMSGSIZE)
+		cb->min_dump_alloc = max(cb->min_dump_alloc,
+					 devlink_nl_dev_dump_size(devlink));
+	return err;
 }
 
 int devlink_nl_get_dumpit(struct sk_buff *msg, struct netlink_callback *cb)
diff --git a/net/devlink/netlink.c b/net/devlink/netlink.c
index a8eda727bff1..57d2ee4d73d0 100644
--- a/net/devlink/netlink.c
+++ b/net/devlink/netlink.c
@@ -172,6 +172,16 @@ int devlink_nl_put_nested_handle(struct sk_buff *msg, struct net *net,
 	return -EMSGSIZE;
 }
 
+/* upper bound of what devlink_nl_put_nested_handle() puts */
+size_t devlink_nl_nested_handle_size(struct devlink *devlink)
+{
+	return nla_total_size(0) +
+	       nla_total_size(strlen(devlink_bus_name(devlink)) + 1) +
+	       nla_total_size(strlen(devlink_dev_name(devlink)) + 1) +
+	       nla_total_size(sizeof(u64)) +	/* DEVLINK_ATTR_INDEX */
+	       nla_total_size(sizeof(s32));	/* DEVLINK_ATTR_NETNS_ID */
+}
+
 int devlink_nl_msg_reply_and_new(struct sk_buff **msg, struct genl_info *info)
 {
 	int err;
@@ -402,7 +412,7 @@ static int devlink_nl_inst_single_dumpit(struct sk_buff *msg,
 	devl_unlock(devlink);
 	devlink_put(devlink);
 
-	if (err != -EMSGSIZE)
+	if (err != -EMSGSIZE || !msg->len)
 		return err;
 	return msg->len;
 }
@@ -438,7 +448,7 @@ static int devlink_nl_inst_iter_dumpit(struct sk_buff *msg,
 		state->port_ctx.index_valid = false;
 	}
 
-	if (err != -EMSGSIZE)
+	if (err != -EMSGSIZE || !msg->len)
 		return err;
 	return msg->len;
 }
diff --git a/net/devlink/netlink_gen.c b/net/devlink/netlink_gen.c
index 9e1b4c081a7b..296d6d6e4111 100644
--- a/net/devlink/netlink_gen.c
+++ b/net/devlink/netlink_gen.c
@@ -714,6 +714,7 @@ const struct genl_split_ops devlink_nl_ops[75] = {
 	{
 		.cmd		= DEVLINK_CMD_GET,
 		.validate	= GENL_DONT_VALIDATE_DUMP,
+		.start		= devlink_nl_get_pre_dumpit,
 		.dumpit		= devlink_nl_get_dumpit,
 		.flags		= GENL_CMD_CAP_DUMP,
 	},
-- 
2.51.1

