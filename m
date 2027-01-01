Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29B8C606A31F
	for <intel-wired-lan@archiver.kernel.org>; Sat,  2 Jan 2027 14:12:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=pAno+0sC;
	dkim=pass (1024-bit key, unprotected) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=lmN43jfQ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0888D60600;
	Sat,  2 Jan 2027 14:12:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cMaPN3uKahrc; Sat,  2 Jan 2027 14:12:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 6EFE060606
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798899124;
	b=EZ9jhPGePHD9h6YjYU9xTNuKQLUdXxCzf/xthfMTatflOuL2+v2dyoW3zoCgFAeihflT
	 pvkejioc+xCxeqpCvFwv3snsOwSq6c6wTUWaKeIp5XcDK1m/9luTlW2/dFC5wgoAjjxhU
	 fqOrZWiQ8/mx/NsnVhh6B6CF+8y/IpU3dDqgs5xi+JhXv+IVcFwf1jixA2UEpphOBFv1u
	 XbjoNpjAKZvqIuk4774G2mQ5NJXyUfMG+NbVhQSNKwy7eBvG8rPvnNIPo9FXisJih63Cq
	 BGgZZmaG+gKe9M0OfH/5hSF3H025qi13RPtpxdvPplgjgQzZi8MNfmrD2x+4WOknddg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798899124;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 DKIM-Signature:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=n6N6/hiyfLeQXfH3Zog9nbmUwNkpTe2Z8Cy4bnFkvZ8=;
	b=oSeklp4J7X13hBuBOdORm6R3uUf1DkHxarAbpWiKAGJZ2QDOrif/nByVasIpXIbtAM6/
	 9fOYsZeOYEHgIPwysUF/io+nkhZU7JVo6tw6w+2VqcfllsQ/eK1ODVJXYyiXLHGdsByKl
	 vGbQZSO9TXdaThuPQhjyiZaAXaj0IzWnGJPwaiIC5PGBno1EV6a2RdINdO6N1NkIQkiJu
	 /4l0DK15radO7xsLYYKxjw6ORgumWglel642CsW+3IM5XpytbOt4HVWQ10gN8GSrSdc8k
	 0iJwkKcxosnSolp0hNHfQneIqv8ql+L/iz+5erJENBYiEP76hjMoIUHN2+rW/sDRkcg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798899124;
	bh=n6N6/hiyfLeQXfH3Zog9nbmUwNkpTe2Z8Cy4bnFkvZ8=;
	h=From:To:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=pAno+0sCrWU/17eoxEu50MQf47S5D33/xOTdZvvFFJATqBpno0l/7OUurFbFBxw5R
	 fWiJGxFw4RIzP+maLnqTnCG/IXtYcU+WtlWXshYKD3v22MXFuVoFPPv42tCOKtQsJq
	 HexW5SyNNHt0Gm8+4flPJ10J85omP5aW9m3cgmgIM83ZUtBQGsN9S/uXhV4abVTDiZ
	 MSR3Jw4omLe6BPTVjDpfL+r+OoFwohMt5PIl0W9Zk6YnmLBlTF4LhULaQkTZAbPulJ
	 eBdl5uUBfPjQvMNq0oqTLhO7uaTvAn8y0PgA6Jjg948WM6KoX38hm+GVsHdSUwloww
	 d4LAXan3IFObw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6EFE060606;
	Sat,  2 Jan 2027 14:12:04 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 50696960
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 17:21:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 35EDE40720
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 17:21:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Y3ybDj3plJks for <intel-wired-lan@lists.osuosl.org>;
 Fri,  1 Jan 2027 17:21:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 5E6DF406D4
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=206.189.79.184
X-Greylist: delayed 212 seconds by postgrey-1.37 at util1.osuosl.org;
 Fri, 01 Jan 2027 17:21:39 UTC
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn
 header.a=rsa-sha256 header.s=dkim header.b=lmN43jfQ
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=206.189.79.184;
 helo=zg8tmja2lje4os43os4xodqa.icoremail.net;
 envelope-from=wang-p23@mails.tsinghua.edu.cn; receiver=<UNKNOWN> 
Received: from zg8tmja2lje4os43os4xodqa.icoremail.net
 (zg8tmja2lje4os43os4xodqa.icoremail.net [206.189.79.184])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5E6DF406D4
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 17:21:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Subject:Date:
 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
 bh=n6N6/hiyfLeQXfH3Zog9nbmUwNkpTe2Z8Cy4bnFkvZ8=; b=lmN43jfQGQ5ur
 FM7Rlj5Dyc31Rk1YOXDGcHwx1FgsKhxWYvXONtVTy3cCpqCHKWtPW+yA8M0qn0Bu
 tylhdlgc+NvUcPWU8xKqUuZALO+IdalHlRh44BSs42UnMzvaceIKl8210+l05sCE
 0IZx8iOmudryAp4BYT/Cdq83uYmFBs=
Received: from localhost.localdomain (unknown [59.66.217.214])
 by web1 (Coremail) with UTF8SMTPA id yAQGZQAXnbig4DdrJaNkAA--.63090S2;
 Sat, 02 Jan 2027 01:21:37 +0800 (CST)
From: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
To: intel-wired-lan@lists.osuosl.org
Subject: [BUG] ice: devl_lock deadlock between devlink reload and
 pf->serv_task health reports
Date: Sat,  2 Jan 2027 01:21:30 +0800
Message-ID: <20270101171739.14374-1-wang-p23@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: yAQGZQAXnbig4DdrJaNkAA--.63090S2
X-Coremail-Antispam: 1UD129KBjvJXoWxXryUWrykXFW3trWxXFy8AFb_yoW5KrWUpF
 ZxGFy3Gr97tryIg3Z2qF1UZry5W3s5Jw45Xr13trn3Ca1UAF1Ivry0gFySqFW5C3s3KFy0
 qFy0qr1av3yDAa7anT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDU0xBIdaVrnRJUUU9vb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I2
 0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
 A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xII
 jxv20xvEc7CjxVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_Cr0_Gr1UM28EF7xvwV
 C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq
 07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r126r
 1DMcIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vI
 r41lc7CjxVAaw2AFwI0_GFv_Wrylc2xSY4AK67AK6r4l42xK82IYc2Ij64vIr41l4I8I3I
 0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWU
 GVWUWwC2zVAF1VAY17CE14v26r1j6r15MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI
 0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26F4j6r4UJwCI42IY6xAIw20EY4v20xva
 j40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JV
 W8JrUvcSsGvfC2KfnxnUUI43ZEXa7IUYuCJJUUUUU==
X-CM-SenderInfo: 5zdqwgrsstqzpdlo2hxwvl0wxkxdhvlgxou0/1tbiAgQTCWs21LCW7AAAsf
X-Mailman-Approved-At: Sat, 02 Jan 2027 14:11:46 +0000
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi maintainers,

A static concurrency/deadlock analysis tool flagged an AB-BA deadlock in
drivers/net/ethernet/intel/ice/ between devlink reload and devlink
health reporting from pf->serv_task (inspected on mainline commit
ec4bfec84a86). We checked the lock ordering by hand and reproduced
the wait on the Tx hang path in a controlled QEMU test.

Note on Prior Discussion
------------------------
Automated reviews of Vincent Choinière's Tx hang dump patch flagged
this pre-existing lock inversion. Vincent acknowledged it on v2 and
offered to help test a fix.
  https://lore.kernel.org/r/YT4PR01MB64729023ADDEA05B9BDF7F064BE3752@YT4PR01MB647290.CANPRD01.PROD.OUTLOOK.COM/
On v3 he welcomed a separate fix for the inversion.
  https://lore.kernel.org/r/179414851949.994134.15149868204650152541@kernel.org
  https://lore.kernel.org/r/YT4PR01MB647290B9E40B791D7EC2A7501EE37F2@YT4PR01MB647290.CANPRD01.PROD.OUTLOOK.COM/

Commit bfa7e6ad25ac fixed the stale skb in the Tx hang dump. We found
no follow-up fix for the lock inversion in the public archives we
checked. We are reporting our runtime observations separately to ask
how best to address the shared locking issue.

Root Cause & Locking Cycle
--------------------------
devlink_nl_reload_doit() holds devl_lock(devlink) across
ice_devlink_reload_down() -> ice_devlink_reinit_down() ->
ice_deinit_dev() (as well as the ice_devlink_reinit_up() rollback path).
ice_deinit_dev() calls ice_service_task_stop(), which waits in
cancel_work_sync(&pf->serv_task).

Concurrently, pf->serv_task (ice_service_task() and
ice_service_task_recovery_mode()) reports Tx hang (2a82874a3b7b), MDD
(bc1027473986), firmware, and port (85d6164ec56d) health events via
devlink_health_report(). Because all four ice health reporters define a
.dump callback, auto_dump is enabled by default and
devlink_health_report() blocks on devl_lock(devlink):

  devlink_nl_reload_doit() [holds devl_lock(devlink)]
    -> ice_devlink_reload_down() -> ice_deinit_dev()
      -> ice_service_task_stop()
        -> cancel_work_sync(&pf->serv_task) [waits for serv_task]

  ice_service_task() / ice_service_task_recovery_mode()
    -> ice_report_{tx_hang,mdd_event}() /
       ice_process_health_status_event()
      -> devlink_health_report()
        -> devl_lock(devlink) [blocks]

Blocking pf->serv_task on devl_lock() can also stall
ice_clean_adminq_subtask(), which devlink flash updates wait on via
ice_aq_wait_for_event().

Controlled QEMU Observation
---------------------------
In a 5-vCPU x86_64 SMP QEMU VM (CONFIG_PROVE_LOCKING=y) on ec4bfec84a86,
an out-of-tree module registered ice_tx_hang_reporter_ops on a devlink
instance, held devl_lock(), queued ice_service_task() with a prepared Tx
hang buffer, waited 60 ms, and called ice_deinit_dev(). Lockdep reported
the circular locking dependency and both tasks blocked across our 4.5s
watchdog window.

We exercised only the Tx hang reporter in QEMU. Our observations
about MDD, firmware and port reporting come from code inspection.
We did not run kernel selftests or test on physical Intel E800 hardware.

Design Question
---------------
How would the maintainers prefer to decouple health reporting from
pf->serv_task while preserving Tx hang dump snapshots, fw/port status
visibility for .diagnose/.dump, and ordering with ice_health_clear()
across resets?

Best regards,
Pei Wang

