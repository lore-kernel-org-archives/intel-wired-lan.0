Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94F6C606A31A
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 15:34:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=UEO10jWP;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=jIpjtgck
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 79D5B60AB3;
	Thu, 10 Dec 2026 15:34:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SN25SUZ4pC7R; Thu, 10 Dec 2026 15:34:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C98FB60AB6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796916853;
	b=AQh5gMixuTJThe4ZUy0QqMblCkohMMgU0dh47xF9dY19s2U4NNI909CkhF8lLrU5TL8u
	 15xHfUFUjZE5hMaFwNXMA2IU130EuZWvqwGE1345dk0Z/jBaWq9vNZsU57mx51SV0cvdP
	 RLx6BUSYWP54RwGyGnhjaKtRYUA9KZnkHA+3P4ztLEYuE4xE4ZwossT/unlcic40dwfE4
	 al2PQFNot4xuqSJ0BU7qTWnQedSw4WW9vJmGMb8YrHYWnxWQfh6FauLYKYblm3QUhSy8G
	 pPBt8U2qI1aZB19EB1GQdyzkls6v5atTVcM5Ct0Z0eUaKs1UbY+GISCFOcmQLOz5RrQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796916853;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=7thbcf4pN+UyGsOC1SXN969j+FfuKBMLBY/0WAtik2M=;
	b=F9VkAnEVYuPazeEDKwiBHP1U9uA/CCUDG8C1wK9tUYHcbBi+eMhGVh9M4H500yGwY//y
	 U8uXOyg5LEqxU/wp2udcYIQEqP/v48vlQKA2MJAhboPnc+AWtg2V7h8yMxbOS37ddDUfr
	 /B9rYwGzX46gLuxhuFfanZHMdxZ4OqvJ5k6FCgV+y4hhG5XbdQ460oaoaq9+gifR9A3s/
	 QANRVqwzNl/2DBEaO6rTDPRRCk4tfYOpGkTQ2JfolyewxMZgjCJ/MWKur2yTJbIDKrOEX
	 Iw+GJK3zYjxFE/i3VQ28tRai9rUK9JtItYyBnHktQVM9ym0JWYgdoJAJO8KyxNSJGzA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796916853;
	bh=7thbcf4pN+UyGsOC1SXN969j+FfuKBMLBY/0WAtik2M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=UEO10jWPYgTr+TzBBvzUlXCBpiPVv0lMmRL5UoopB8vByU1ublJD5VClm1U1B8Xzw
	 gI5uBMQuhW0YDnaimMJB7gHHqypUnbaVg1lhK8J6G+73n1vHXYGdBccDEUzx/IRncV
	 IwE/9kzg/IKkzDlfSl3vOufjueZBP4E5kC1P4jatu4R/A8TVKm8od6BeWT4lBJxWHm
	 EbzGOlWJ2djJ1nHazQyWWymC2q3OYmfRKwOEF/PGESY9SB50faf9QJlNNoMDReA+a8
	 JtBwcNTRGwepAta353Ma7SiQyKk/gUTn9gmrqmBc2RdGGqHYt8Gc4kHOT2IzKkESDc
	 87yj3NNi3eQQg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C98FB60AB6;
	Thu, 10 Dec 2026 15:34:13 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id DD5D036A
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 15:34:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id CF48B400E4
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 15:34:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8yUZfXdvr5eT for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 15:34:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org D7A77400C4
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:102:465::105"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:102:465::105; helo=mout-b-105.mailbox.org;
 envelope-from=antonio@mandelbit.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mandelbit.com header.i=@mandelbit.com
 header.a=rsa-sha256 header.s=MBO0001 header.b=jIpjtgck
Received: from mout-b-105.mailbox.org (mout-b-105.mailbox.org
 [IPv6:2001:67c:2050:102:465::105])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D7A77400C4
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 15:34:10 +0000 (UTC)
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-b-105.mailbox.org (Postfix) with ESMTPS id 4jlcFB5FQdz9s1g;
 Thu, 10 Dec 2026 16:34:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1796916846;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=7thbcf4pN+UyGsOC1SXN969j+FfuKBMLBY/0WAtik2M=;
 b=jIpjtgckvbTzfW9LcvQ3aoKnYbZX84CkBLdwr6Fwy23XZYtU2tr6lhHfrsVLJON5Q5w3jD
 Rkmpvs2OZr886c2TtP+gVKV4y1Mg6r9L0ffH4UzAMtQJWkXUUDBULcHLMYQJqUfZ8mch0l
 27C7fv1Z33eOoXP3LiBCqLRJuQOZ2DCr6PlKTizYLRWS/AC8p1/yTt7IUP0sZTgl92R9Wv
 R6h1aKbdbTaRK5neDlZ5yk+pFN67yaYBw5A7UCXsjmvN1CVZse3J/2vqTHwjsQsXYdhMBg
 gJi2/X51K0c9ygC7MYex3XlL4cMfJYKRW4O79BN3z2oLN15sn3ehXj9xQQ3vUg==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates
 2001:67c:2050:b231:465::2 as permitted sender)
 smtp.mailfrom=antonio@mandelbit.com
From: Antonio Quartulli <antonio@mandelbit.com>
To: intel-wired-lan@lists.osuosl.org
Cc: Antonio Quartulli <antonio@mandelbit.com>, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 janislacis06@gmail.com, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, sdf@fomichev.me,
 sriram.yagnaraman@ericsson.com, kurt@linutronix.de,
 maciej.fijalkowski@intel.com, hkallweit1@gmail.com, joe@dama.to,
 rafael@kernel.org, sven.auhagen@voleatech.de, netdev@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
 bpf@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net v7 4/7] igb: keep the stack's Rx queues that still
 have an XSK pool
Date: Thu, 10 Dec 2026 16:33:52 +0100
Message-ID: <20261210153355.1911412-4-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179625985367.3146.3321880417480115004@kernel.org>
References: <20261202002317.3140591-5-antonio@mandelbit.com>
 <179625985367.3146.3321880417480115004@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jlcFB5FQdz9s1g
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> This isn't a bug, but should the comment above this call be updated too?

Updated in v8.
